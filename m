From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/chromium: simple option to install chromium system-wide
Date: Mon, 14 Apr 2025 17:38:46 +0000
Message-ID: <394028.rc2042615380@nixpkgs.nixlore.dev>
In-Reply-To: <394028.patch.c607c80daea8@nixpkgs.nixlore.dev>
References: <394028@nixpkgs.nixlore.dev> <394028.patch.c607c80daea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394028#discussion_r2042615380
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
> @@ -15,14 +15,84 @@ let
> [...]
>    options = {
>      programs.chromium = {
> -      enable = lib.mkEnableOption "policies for chromium based browsers like Chromium, Google Chrome or Brave";
> +      enable = lib.mkEnableOption "Enable Chrome or Chromium browser";
> +
> +      package = lib.mkOption {
> +        type = lib.types.package;
> +        default = null;

Add a comment here that it is intentionally set to null, to maintain compatibility with old behaviour.
