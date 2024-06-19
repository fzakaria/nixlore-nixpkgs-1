From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Wed, 19 Jun 2024 21:41:02 +0000
Message-ID: <316975.rc1646708028@nixpkgs.nixlore.dev>
In-Reply-To: <316975.rc1646700755@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev> <316975.rc1646700755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#discussion_r1646708028
X-GitHub-Login: PassiveLemon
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

What should the default be then? I think using software encoding as a default is fine as it should work for everyone. The config module is something the user has the specifically enable. We can't use Nvenc because its proprietary and Vaapi doesn't cover all GPUs (unless that does include Nvidia?)
