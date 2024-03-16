From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Sat, 16 Mar 2024 12:56:34 +0000
Message-ID: <293058.rc1527169536@nixpkgs.nixlore.dev>
In-Reply-To: <293058.patch.14bc85cffc12@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.patch.14bc85cffc12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1527169536
X-GitHub-Login: ckiee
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

[Non-blocking] How do we know we are the only default runtime? Currently there's only vanilla monado and WiVRn so this isn't pressing yet, but we'll want to make that error nicer at some point.
