From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calaos_installer: modernize, move to by-name
Date: Sun, 20 Apr 2025 02:12:07 +0000
Message-ID: <399863.rc2051617075@nixpkgs.nixlore.dev>
In-Reply-To: <399863.patch.c6f88a97d5ec@nixpkgs.nixlore.dev>
References: <399863@nixpkgs.nixlore.dev> <399863.patch.c6f88a97d5ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399863#discussion_r2051617075
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/calaos_installer/package.nix b/pkgs/by-name/ca/calaos_installer/package.nix
> @@ -1,31 +1,29 @@
> [...]
>    version = "3.11";
>  
>    src = fetchFromGitHub {
>      owner = "calaos";
>      repo = "calaos_installer";
> -    rev = "v${version}";
>      sha256 = "sha256-e/f58VtGmKukdv4rIrGljXhA9d/xUycM5V6I1FT5qeY=";
> +    rev = "v${finalAttrs.version}";

```suggestion
    hash = "sha256-e/f58VtGmKukdv4rIrGljXhA9d/xUycM5V6I1FT5qeY=";
    tag = "v${finalAttrs.version}";
```
if we are modernizing
