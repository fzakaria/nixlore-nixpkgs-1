From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpu-screen-recorder: fix systemd ExecStart
Date: Tue, 04 Mar 2025 18:41:26 +0000
Message-ID: <367548.rc1980024088@nixpkgs.nixlore.dev>
In-Reply-To: <367548.rc1979655054@nixpkgs.nixlore.dev>
References: <367548@nixpkgs.nixlore.dev> <367548.rc1979655054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367548#discussion_r1980024088
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
> @@ -28,6 +28,10 @@ in
>    };
>  
>    config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ package ];
> +
> +    systemd.packages = [ package ];

Humm, I'd recommend creating a sub option `cfg.systemd.enable` which would set the `WantedBy` (guarded with mkDefault) on the module, thus effectively enabling the systemd service. If the config option is false, it wouldn't do anything, though we could explicitly set `systemd.user.services.gpu-screen-recorder.enable = false`.
