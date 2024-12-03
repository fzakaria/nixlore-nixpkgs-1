From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cryptodev: 1.13 -> 1.14
Date: Tue, 03 Dec 2024 16:40:12 +0000
Message-ID: <359871.rc1868058993@nixpkgs.nixlore.dev>
In-Reply-To: <359871.patch.5c2af8e353dd@nixpkgs.nixlore.dev>
References: <359871@nixpkgs.nixlore.dev> <359871.patch.5c2af8e353dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359871#discussion_r1868058993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cryptodev/default.nix b/pkgs/os-specific/linux/cryptodev/default.nix
> @@ -2,28 +2,20 @@
> [...]
> +  name = "${finalAttrs.pname}-${kernel.version}";
>  
>    src = fetchFromGitHub {
>      owner = "cryptodev-linux";
>      repo = "cryptodev-linux";
> -    rev = pname;
> -    hash = "sha256-EzTPoKYa+XWOAa/Dk7ru02JmlymHeXVX7RMmEoJ1OT0=";
> +    rev = finalAttrs.pname;

```suggestion
    rev = finalAttrs.version;
```
