From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/nbfc-linux: init
Date: Tue, 18 Mar 2025 11:26:19 +0000
Message-ID: <390869.rc2000828836@nixpkgs.nixlore.dev>
In-Reply-To: <390869.rc2000588968@nixpkgs.nixlore.dev>
References: <390869@nixpkgs.nixlore.dev> <390869.rc2000588968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390869#discussion_r2000828836
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/nbfc-linux.nix b/nixos/modules/services/hardware/nbfc-linux.nix
> @@ -0,0 +1,61 @@
> [...]
> +    systemd.services.nbfc-linux = {
> +      enable = true;
> +      description = "NoteBook FanControl";
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig.Type = "simple";
> +      path = [ pkgs.kmod ];
> +      script = "${pkgs.nbfc-linux}/bin/nbfc_service --config-file /etc/nbfc-linux/config.json";
> +    };

upstreams systemd unit (we should probably use that one instead also) uses `nbfc start` and `nbfc stop`, why do we need to differ here?
