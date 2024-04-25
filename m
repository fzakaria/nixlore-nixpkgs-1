From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mesa 24.1
Date: Thu, 25 Apr 2024 15:09:06 +0000
Message-ID: <306791.rc1579671080@nixpkgs.nixlore.dev>
In-Reply-To: <306791.rc1579662920@nixpkgs.nixlore.dev>
References: <306791@nixpkgs.nixlore.dev> <306791.rc1579662920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306791#discussion_r1579671080
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -272,6 +282,8 @@ self = stdenv.mkDerivation {
>      (lib.mesonOption "video-codecs" "all")
>    ] ++ lib.optionals (vulkanLayers != []) [
>      (lib.mesonOption "vulkan-layers" (builtins.concatStringsSep "," vulkanLayers))
> +  ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [

Not sure, it might get messy with how I'm pulling intel_clc from a native build.
