From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alist: add update.nix
Date: Sat, 23 Nov 2024 16:14:20 +0000
Message-ID: <358335.rc1855219302@nixpkgs.nixlore.dev>
In-Reply-To: <358335.patch.67015516a998@nixpkgs.nixlore.dev>
References: <358335@nixpkgs.nixlore.dev> <358335.patch.67015516a998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358335#discussion_r1855219302
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alist/update.nix b/pkgs/by-name/al/alist/update.nix
> @@ -0,0 +1,50 @@
> [...]
> +  curl,
> +  coreutils,
> +  gnused,
> +  jq,
> +  common-updater-scripts,
> +}:
> +
> +lib.getExe (writeShellApplication {

Putting `getExe` here is a bit weird.  What about this?

```
updateScript = lib.getExe ...;
```
