From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: prefix libPath with lib in manifest builder
Date: Tue, 12 Dec 2023 23:37:01 +0000
Message-ID: <273779.c1853025190@nixpkgs.nixlore.dev>
In-Reply-To: <273779@nixpkgs.nixlore.dev>
References: <273779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273779#issuecomment-1853025190
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we're good
```bash
❯ nix build -I nixpkgs=flake:github:ConnorBaker/nixpkgs/fix/cudaPackages-libPath-manifest-builder -f '<nixpkgs>' --arg config '{ allowUnfree = true; }' cudaPackages.cutensor
❯ ls result/lib
libcutensorMg.so  libcutensorMg.so.1  libcutensorMg.so.1.7.0  libcutensorMg_static.a  libcutensor.so  libcutensor.so.1  libcutensor.so.1.7.0  libcutensor_static.a
```
Btw I only now noticed that `pname = "libcutensor"` but the attribute is `"cutensor"`. Has it always been this way? 🤔
