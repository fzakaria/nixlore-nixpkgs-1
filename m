From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatd: init at 1.1.2
Date: Mon, 08 Jul 2024 15:04:36 +0000
Message-ID: <325099.rc1668815248@nixpkgs.nixlore.dev>
In-Reply-To: <325099.patch.a7ef773882fa@nixpkgs.nixlore.dev>
References: <325099@nixpkgs.nixlore.dev> <325099.patch.a7ef773882fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325099#discussion_r1668815248
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatd/package.nix b/pkgs/by-name/ch/chatd/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +      --replace-fail "import fs from 'fs';" "import fs from 'fs';import os from 'os';" \
> +      --replace-fail 'path.dirname(path.dirname(url.fileURLToPath(import.meta.url)))' 'path.join(os.homedir(), ".cache", "chatd")'
> +
> +    rm -rf $out/share/electron{,-winstaller} $(find $out -name 'win32')
> +    find $out/share/chatd/node_modules -name '*.exe' -delete
> +    find $out/share/chatd/node_modules -name '*.dll' -delete
> +    find $out/share/chatd/node_modules -name '*.pdb' -delete
> +    find $out/share/chatd/node_modules -name '*.pdb' -delete

```suggestion
    find $out/share/chatd/node_modules -name '*.exe' -or -name '*.dll' -or -name '*.pdb' -delete
```
the pdf line was diplicated, right?
