From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/chromium: simple option to install chromium system-wide
Date: Fri, 04 Apr 2025 09:55:06 +0000
Message-ID: <394028.rc2028492296@nixpkgs.nixlore.dev>
In-Reply-To: <394028.patch.c607c80daea8@nixpkgs.nixlore.dev>
References: <394028@nixpkgs.nixlore.dev> <394028.patch.c607c80daea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394028#discussion_r2028492296
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
> @@ -22,7 +22,17 @@ in
>  
>    options = {
>      programs.chromium = {
> -      enable = lib.mkEnableOption "policies for chromium based browsers like Chromium, Google Chrome or Brave";
> +      enable = lib.mkEnableOption "{command}`chromium` policies";
> +
> +      package = lib.mkOption {

IMO we should do that properly with a release notes entry and not create files when the enable option is set to false. That is unexpected and doesn't align with the standard module expectations.
