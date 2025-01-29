From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] console-setup: init at 1.234
Date: Wed, 29 Jan 2025 20:11:00 +0000
Message-ID: <375929.rc1934518390@nixpkgs.nixlore.dev>
In-Reply-To: <375929.patch.025dd66b8724@nixpkgs.nixlore.dev>
References: <375929@nixpkgs.nixlore.dev> <375929.patch.025dd66b8724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375929#discussion_r1934518390
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/console-setup/package.nix b/pkgs/by-name/co/console-setup/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +stdenvNoCC.mkDerivation rec {
> +  pname = "console-setup";
> +  version = "1.233";
> +
> +  # Git repo: https://salsa.debian.org/installer-team/console-setup.git
> +  # But it seems to be offline
> +  src = fetchzip {
> +    url = "https://deb.debian.org/debian/pool/main/c/console-setup/console-setup_${version}.tar.xz";

```suggestion
    url = "https://deb.debian.org/debian/pool/main/c/console-setup/console-setup_${finalAttrs.version}.tar.xz";
```
