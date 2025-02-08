From: "Erethon" <Erethon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-alertmanager: init module
Date: Sat, 08 Feb 2025 20:01:20 +0000
Message-ID: <378966.rc1947938743@nixpkgs.nixlore.dev>
In-Reply-To: <378966.rc1938641956@nixpkgs.nixlore.dev>
References: <378966@nixpkgs.nixlore.dev> <378966.rc1938641956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378966#discussion_r1947938743
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-alertmanager.nix b/nixos/modules/services/matrix/matrix-alertmanager.nix
> @@ -0,0 +1,71 @@
> [...]
> +      description = "A bot to receive Alertmanager webhook events and forward them to chosen rooms.";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        DynamicUser = true;
> +        Restart = "always";
> +        RestartSec = "10s";
> +        ExecStart = "${cfg.package}/bin/matrix-alertmanager";

TIL, thank you!
