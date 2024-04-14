From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: 3.14.2 -> 3.14.3
Date: Sun, 14 Apr 2024 17:36:57 +0000
Message-ID: <303785.rc1564829029@nixpkgs.nixlore.dev>
In-Reply-To: <303785.patch.a968825151d4@nixpkgs.nixlore.dev>
References: <303785@nixpkgs.nixlore.dev> <303785.patch.a968825151d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303785#discussion_r1564829029
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
> @@ -99,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
>      glm
>    ] ++ lib.optionals enableWsi [
>      vulkan-headers
> -  ] ++ lib.optionals enableExecutable [
> +  ] ++ lib.optionals enableExecutable (wlroots.buildInputs ++ [  # gamescope uses a custom wlroots branch

Interesting and simple solution
