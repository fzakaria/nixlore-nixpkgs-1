From: "YodaDaCoda" <YodaDaCoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/nbfc-linux: init
Date: Tue, 18 Mar 2025 12:13:02 +0000
Message-ID: <390869.rc2000910920@nixpkgs.nixlore.dev>
In-Reply-To: <390869.rc2000588968@nixpkgs.nixlore.dev>
References: <390869@nixpkgs.nixlore.dev> <390869.rc2000588968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390869#discussion_r2000910920
X-GitHub-Login: YodaDaCoda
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

aight so... now not passing the config directly but it is using the `nbfc` exe like upstream. thoughts?
