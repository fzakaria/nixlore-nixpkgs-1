From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pcscd: Add extraArgs option
Date: Thu, 01 Feb 2024 08:24:01 +0000
Message-ID: <274662.rc1473989672@nixpkgs.nixlore.dev>
In-Reply-To: <274662.rc1429123361@nixpkgs.nixlore.dev>
References: <274662@nixpkgs.nixlore.dev> <274662.rc1429123361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274662#discussion_r1473989672
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pcscd.nix b/nixos/modules/services/hardware/pcscd.nix
> @@ -71,7 +78,7 @@ in
>        # around it, we force the path to the cfgFile.
>        #
>        # https://github.com/NixOS/nixpkgs/issues/121088
> -      serviceConfig.ExecStart = [ "" "${getBin package}/bin/pcscd -f -x -c ${cfgFile}" ];
> +      serviceConfig.ExecStart = [ "" "${lib.getExe package} -f -x -c ${cfgFile} ${lib.concatStringsSep " " cfg.extraArgs}" ];

I have decided to use `lib.escapeShellArgs`. Thank you!
