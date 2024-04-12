From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hidviz: Init at 0.2
Date: Fri, 12 Apr 2024 23:02:46 +0000
Message-ID: <303695.rc1563319904@nixpkgs.nixlore.dev>
In-Reply-To: <303695.patch.d3992ec28ba6@nixpkgs.nixlore.dev>
References: <303695@nixpkgs.nixlore.dev> <303695.patch.d3992ec28ba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303695#discussion_r1563319904
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hidviz/package.nix b/pkgs/by-name/hi/hidviz/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "hidviz";
> +  version = "0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "hidviz";
> +    repo = pname;

(I also won't block merge over this, but using `repo = pname` is discouraged for newer packages as well, since it's a bit of a useless use of `rec` anyway, doesn't save any time or energy or space, and if, for example, a downstream derivation overrides this one but changes the pname (e.g. to add `-extras`), it will unexpectedly stop working)
