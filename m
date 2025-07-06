From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: finish moving to `by-name`; refactor
Date: Sun, 06 Jul 2025 12:40:09 +0000
Message-ID: <406638.rc2188237712@nixpkgs.nixlore.dev>
In-Reply-To: <406638.patch.5c3b43ab65a7@nixpkgs.nixlore.dev>
References: <406638@nixpkgs.nixlore.dev> <406638.patch.5c3b43ab65a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406638#discussion_r2188237712
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
> @@ -36,11 +214,228 @@ buildXenPackage.override { inherit python3Packages; } {
> [...]
> +      "XEN_WHOAMI=${finalAttrs.pname}"
> +      "XEN_DOMAIN=${finalAttrs.vendor}"
> +
> +      "GIT=${getExe' coreutils "false"}"
> +      "WGET=${getExe' coreutils "false"}"
> +      "EFI_VENDOR=${finalAttrs.vendor}"
> +      "INSTALL_EFI_STRIP=1"
> +      "LD=${getExe' binutils-unwrapped-all-targets "ld"}"

I suspect we'll need to replace this with something like the following

```
preBuild = ''
  appendToVar makeFlags "LD=$(LD)"
'';
```

due to building with cross-compilation.
