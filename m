From: "joscha" <joscha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tagspaces: init at 5.9.2
Date: Tue, 26 Nov 2024 10:28:13 +0000
Message-ID: <336094.rc1858218492@nixpkgs.nixlore.dev>
In-Reply-To: <336094.rc1858168497@nixpkgs.nixlore.dev>
References: <336094@nixpkgs.nixlore.dev> <336094.rc1858168497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336094#discussion_r1858218492
X-GitHub-Login: joscha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tagspaces/package.nix b/pkgs/by-name/ta/tagspaces/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "tagspaces";
> +  version = "5.9.2";
> +
> +  src = fetchurl {
> +    url = "https://github.com/tagspaces/tagspaces/releases/download/v${version}/tagspaces-linux-amd64-${version}.deb";

I am not sure I follow - I understand it is preferred to build from source, but there are other packages (https://github.com/NixOS/nixpkgs/blob/a833a6d94a8e6224e8e6c09ed3d47860665f67ee/pkgs/by-name/mo/mos/package.nix#L11 - this is the first match that came up when I searched, it wasn't picked because I know it) which use the dmg to enable use. We could use this until we can build it in the future or is that unacceptable?
