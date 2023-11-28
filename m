From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Perlless Activation
Date: Tue, 28 Nov 2023 22:46:17 +0000
Message-ID: <270727.rc1408508331@nixpkgs.nixlore.dev>
In-Reply-To: <270727.r1754086695@nixpkgs.nixlore.dev>
References: <270727@nixpkgs.nixlore.dev> <270727.r1754086695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270727#discussion_r1408508331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
> @@ -150,6 +150,12 @@ in
>        "systemd-tmpfiles-setup.service"
>      ];
>  
> +    # Allow systemd-tmpfiles to be restarted by switch-to-configuration.
> +    systemd.services."systemd-tmpfiles-setup" = {
> +      unitConfig.RefuseManualStop = "no";
> +      restartTriggers = [ "${config.environment.etc."tmpfiles.d".source}" ];

```suggestion
      restartTriggers = [ config.environment.etc."tmpfiles.d".source ];
```

Btw to reduce useless rebuilds of tmpfiles.d I have a commit in my fork which copies the filed instead of symlinking them so that only actual changes to the files themselve trigger a rebuild and not to anything in the package.
