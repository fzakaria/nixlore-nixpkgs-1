From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-scripts: init at ${linuxHeaders.version}
Date: Mon, 06 May 2024 16:08:34 +0000
Message-ID: <301260.rc1591232706@nixpkgs.nixlore.dev>
In-Reply-To: <301260.patch.185f7b4b15cc@nixpkgs.nixlore.dev>
References: <301260@nixpkgs.nixlore.dev> <301260.patch.185f7b4b15cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301260#discussion_r1591232706
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-scripts/package.nix b/pkgs/by-name/li/linux-scripts/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +, lzop
> +, xz
> +, zstd
> +}:
> +
> +let
> +  # Raw unwrapped scripts.
> +  scriptsRaw = stdenvNoCC.mkDerivation {

I don't think there's any reason for this to be a separate derivation.  Either you could `unpackFile` it in your `runCommand` below directly, or you could move what's currently in the `runCommand` into `installPhase` here.
