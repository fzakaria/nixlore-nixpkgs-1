From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Tue, 19 Mar 2024 19:17:49 +0000
Message-ID: <293058.rc1530955402@nixpkgs.nixlore.dev>
In-Reply-To: <293058.rc1527169536@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.rc1527169536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1530955402
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
> @@ -0,0 +1,99 @@
> [...]
> +    services.wivrn = {
> +      enable = mkEnableOption "WiVRn, an OpenXR streaming application";
> +
> +      package = mkPackageOption pkgs "wivrn" { };
> +
> +      openFirewall = mkEnableOption "the default ports in the firewall for the WiVRn server";
> +
> +      defaultRuntime = mkEnableOption ''

Perhaps we could have some kind of `hardware.openxr` interface where one can configure the default runtime and potentially other openxr-loader options
