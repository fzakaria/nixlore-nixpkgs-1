From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {qbittorrent, qbirttorrent-nox}: add mainProgram
Date: Wed, 26 Jun 2024 08:36:59 +0000
Message-ID: <322548.rc1654383315@nixpkgs.nixlore.dev>
In-Reply-To: <322548.rc1654378697@nixpkgs.nixlore.dev>
References: <322548@nixpkgs.nixlore.dev> <322548.rc1654378697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322548#discussion_r1654383315
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/qbittorrent/default.nix b/pkgs/applications/networking/p2p/qbittorrent/default.nix
> @@ -95,6 +91,13 @@ stdenv.mkDerivation rec {
> [...]
> +    maintainers = with maintainers; [
> +      Anton-Latukha
> +      kashw2
> +    ];
> +    mainProgram =
> +      "qbittorrent"
> +      + lib.optionalString (guiSupport && qtVersion == "5") "-qt5"
> +      + lib.optionalString (!guiSupport) "-nox";

As I've had it described to me, this is an anti pattern.

However yes it would be.
