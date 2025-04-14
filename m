From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] liblzf: init at 3.6
Date: Mon, 14 Apr 2025 10:30:21 +0000
Message-ID: <385666.rc2041869579@nixpkgs.nixlore.dev>
In-Reply-To: <385666.patch.7133f618d560@nixpkgs.nixlore.dev>
References: <385666@nixpkgs.nixlore.dev> <385666.patch.7133f618d560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385666#discussion_r2041869579
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liblzf/package.nix b/pkgs/by-name/li/liblzf/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "liblzf";
> +  version = "3.6";
> +  shlib_version = "1:0:0"; # for libtool
> +
> +  # used for changelog
> +  cvsTag = "rel-${builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";

Can we move this to a let in?
