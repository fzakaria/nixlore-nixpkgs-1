From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pcscd: Add extraArgs option
Date: Sun, 14 Jan 2024 18:52:19 +0000
Message-ID: <274662.rc1451785135@nixpkgs.nixlore.dev>
In-Reply-To: <274662.rc1429123361@nixpkgs.nixlore.dev>
References: <274662@nixpkgs.nixlore.dev> <274662.rc1429123361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274662#discussion_r1451785135
X-GitHub-Login: jian-lin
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

> That is for systems unit names

No, it isn't.  Please check its [doc](https://github.com/NixOS/nixpkgs/blob/f38266ea8d1c176088264a176236e5b0889f7557/nixos/lib/utils.nix#L56-L74).

[`escapeSystemdPath`](https://github.com/NixOS/nixpkgs/blob/f38266ea8d1c176088264a176236e5b0889f7557/nixos/lib/utils.nix#L42-L54) is for escaping unit names.
