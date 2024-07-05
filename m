From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.cutensor: 1.7.0 -> 2.0.2.4
Date: Fri, 05 Jul 2024 20:23:26 +0000
Message-ID: <324674.c2211375819@nixpkgs.nixlore.dev>
In-Reply-To: <324674@nixpkgs.nixlore.dev>
References: <324674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324674#issuecomment-2211375819
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrote a little python script to automate getting the hashes and sizes, seems to still work for x86_64-linux. The script is

```
import json
import subprocess
import copy
import os
import sys

data = json.load(sys.stdin)

dl_prefix = "https://developer.download.nvidia.com/compute/cutensor/redist/"

def get_info(path):
    o = subprocess.run(["nix-prefetch-url", "--print-path", path],
                           capture_output=True, check=True, text=True)
    sha256, store_path = o.stdout.strip().split("\n")
    fsize = os.path.getsize(store_path)

    o = subprocess.run(["nix-hash", "--type", "md5", "--base16", "--flat", store_path],
                       capture_output=True, check=True, text=True)

    md5 = o.stdout.strip()

    subprocess.run(["nix-store", "--delete", store_path], stdout=subprocess.DEVNULL)

    return {
        "sha256" : sha256,
        "md5"    : md5,
        "size"   : str(fsize)
    }


libs = set(data.keys()).difference({"release_date"})
for lib in libs:
    archs = set(data[lib].keys()).difference({"name", "license", "version"})
    for arch in archs:
        arch_info = data[lib][arch]
        path = dl_prefix + arch_info["relative_path"]
        new_info = get_info(path)
        arch_info.update(new_info)

print(json.dumps(data, indent=2))
```

happy to contrib this if something doesn't already exist and this would be useful to the cudaPackages maintainers.
