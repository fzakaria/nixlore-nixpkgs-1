From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/chromium: simple option to install chromium system-wide
Date: Fri, 04 Apr 2025 17:21:35 +0000
Message-ID: <394028.rc2029181964@nixpkgs.nixlore.dev>
In-Reply-To: <394028.rc2028492296@nixpkgs.nixlore.dev>
References: <394028@nixpkgs.nixlore.dev> <394028.rc2028492296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394028#discussion_r2029181964
X-GitHub-Login: 2hexed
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

I don't know if this could be done or not but could we implement `programs.chromium.enable` to enable the Chromium (or Chrome/Chromium-based) browser and put the policy files (with `programs.chromium.policies`, similar to what we're already doing with `programs.firefox.policies`) according to whatever `programs.chromium.package` is being used

I think a lot of people might confuse that option because there's `programs.firefox.enable`
