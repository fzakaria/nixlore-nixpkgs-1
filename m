From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ida-free: init at `8.4.240320`
Date: Thu, 28 Mar 2024 15:22:52 +0000
Message-ID: <299777.rc1543164837@nixpkgs.nixlore.dev>
In-Reply-To: <299777.patch.559ba6bb59b4@nixpkgs.nixlore.dev>
References: <299777@nixpkgs.nixlore.dev> <299777.patch.559ba6bb59b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299777#discussion_r1543164837
X-GitHub-Login: wegank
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

Can we put this in `runtimeDependencies` with `autoPatchelfHook` added to `nativeBuildInputs`?
