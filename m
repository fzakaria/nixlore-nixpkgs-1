From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cd2netmd-gui: init at 2.1.4
Date: Mon, 14 Apr 2025 14:08:40 +0000
Message-ID: <398002.rc2042222424@nixpkgs.nixlore.dev>
In-Reply-To: <398002.rc2040741023@nixpkgs.nixlore.dev>
References: <398002@nixpkgs.nixlore.dev> <398002.rc2040741023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398002#discussion_r2042222424
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cd2netmd-gui/package.nix b/pkgs/by-name/cd/cd2netmd-gui/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "cd2netmd-gui";
> +  version = "2.1.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "Jo2003";
> +    repo = "cd2netmd_gui";
> +    tag = "v${version}";

Good idea. Implemented `finalAttrs` in place of `rec` and referenced `finalAttrs` also in some other parts of the derivation, like some variables in `postPatch`
