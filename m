From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ida-free: init at `8.4.240320`
Date: Sat, 30 Mar 2024 11:53:40 +0000
Message-ID: <299777.rc1545311384@nixpkgs.nixlore.dev>
In-Reply-To: <299777.rc1543164837@nixpkgs.nixlore.dev>
References: <299777@nixpkgs.nixlore.dev> <299777.rc1543164837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299777#discussion_r1545311384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/ida-free/package.nix b/pkgs/by-name/id/ida-free/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper copyDesktopItems ];
> +
> +  # We just get a runfile in $src, so no need to unpack it.
> +  dontUnpack = true;
> +
> +  installPhase =
> +    let
> +      libraries = [

Yeah, using LD_LIBRARY_PATH for all of them is kinda dirty.
