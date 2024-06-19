From: "xytovl" <xytovl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Wed, 19 Jun 2024 21:48:00 +0000
Message-ID: <316975.rc1646711299@nixpkgs.nixlore.dev>
In-Reply-To: <316975.rc1646700755@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev> <316975.rc1646700755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#discussion_r1646711299
X-GitHub-Login: xytovl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
> @@ -0,0 +1,130 @@
> [...]
> +          '';
> +          default = {
> +            scale = 0.8;
> +            bitrate = 50000000;
> +            encoders = [
> +              {
> +                encoder = "x264";
> +                codec = "h265";

I may not know NixOS enough, if it is meant as a template for user to modify, you can leave x264 encoder with h264 codec.
If it is meant as a safe default, it is better to not have a configuration file at all and let the application decide at run-time.
