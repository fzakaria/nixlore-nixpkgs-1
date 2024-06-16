From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplemoji: init at 0.2.0
Date: Sun, 16 Jun 2024 02:42:58 +0000
Message-ID: <320146.rc1641598097@nixpkgs.nixlore.dev>
In-Reply-To: <320146.rc1641595831@nixpkgs.nixlore.dev>
References: <320146@nixpkgs.nixlore.dev> <320146.rc1641595831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320146#discussion_r1641598097
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplemoji/package.nix b/pkgs/by-name/si/simplemoji/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  runtimeDependencies = [
> +    noto-fonts-color-emoji
> +  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
> +    wayland # libwayland-client.so
> +    libxkbcommon # libxkbcommon.so
> +    xorg.libX11 # libX11.so
> +    xorg.libXcursor # libXcursor.so
> +    xorg.libXi # libXi.so

Looks similar to what is done [here](https://github.com/NixOS/nixpkgs/blob/58b62bb268702b15dbc2f6cff9086e393cb2b931/pkgs/by-name/gu/gupax/package.nix#L71-L79). I don't know if all of those runtime dependencies are necessary, so you might want to check with a tool like `strace`.
