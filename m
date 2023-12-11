From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/hardware/ipu6: update all related packages
Date: Mon, 11 Dec 2023 14:17:33 +0000
Message-ID: <268618.rc1422528685@nixpkgs.nixlore.dev>
In-Reply-To: <268618.rc1422522695@nixpkgs.nixlore.dev>
References: <268618@nixpkgs.nixlore.dev> <268618.rc1422522695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268618#discussion_r1422528685
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/webcam/ipu6.nix b/nixos/modules/hardware/video/webcam/ipu6.nix
> @@ -44,14 +43,13 @@ in
> [...]
> -        ++ optional (cfg.platform == "ipu6ep") icamerasrc-ipu6ep;
> +        ++ optional (cfg.platform == "ipu6ep") icamerasrc-ipu6ep
> +        ++ optional (cfg.platform == "ipu6epmtl") icamerasrc-ipu6epmtl;
>  
>        input = {
>          pipeline = "icamerasrc";
> -        format = mkIf (cfg.platform == "ipu6ep") (mkDefault "NV12");
> +        format = mkIf (cfg.platform != "ipu6") (mkDefault "NV12");

We also support `ipu6epmtl` now (Meteor Lake), which should also use `NV12` AFAIU.
