From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] photonvision: init at 2024.2.3
Date: Wed, 07 Feb 2024 12:42:13 +0000
Message-ID: <286685.rc1481415429@nixpkgs.nixlore.dev>
In-Reply-To: <286685.patch.3609e216a438@nixpkgs.nixlore.dev>
References: <286685@nixpkgs.nixlore.dev> <286685.patch.3609e216a438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286685#discussion_r1481415429
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/photonvision.nix b/nixos/modules/services/video/photonvision.nix
> @@ -0,0 +1,70 @@
> [...]
> +    systemd.services.photonvision = {
> +      description = "PhotonVision, the free, fast, and easy-to-use computer vision solution for the FIRST Robotics Competition";
> +
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/photonvision";

```suggestion
        ExecStart = lib.getExe cfg.package;
```

The package might have an executable with a different name.
