From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Thu, 12 Dec 2024 23:32:13 +0000
Message-ID: <347797.rc1883029789@nixpkgs.nixlore.dev>
In-Reply-To: <347797.rc1882912806@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev> <347797.rc1882912806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#discussion_r1883029789
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vpp.nix b/nixos/modules/services/networking/vpp.nix
> @@ -0,0 +1,525 @@
> [...]
> +          RuntimeDirectory = "vpp";
> +        };
> +        wantedBy = [ "multi-user.target" ];
> +      };
> +      instances = lib.attrValues cfg.instances;
> +    in
> +    lib.mkIf (lib.any (v: v.enable) instances) {
> +      environment.systemPackages = with pkgs; [

Nice idea with `cfg.package`, unfortunately it's not feasible here since the option is instance-specific. Removed the `with` though.
