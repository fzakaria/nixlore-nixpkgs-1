From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scion: init
Date: Mon, 25 Mar 2024 16:01:00 +0000
Message-ID: <298737.rc1537838240@nixpkgs.nixlore.dev>
In-Reply-To: <298737.rc1536926953@nixpkgs.nixlore.dev>
References: <298737@nixpkgs.nixlore.dev> <298737.rc1536926953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298737#discussion_r1537838240
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/scion/scion-control.nix b/nixos/modules/services/networking/scion/scion-control.nix
> @@ -0,0 +1,69 @@
> [...]
> +      description = "SCION Control Service";
> +      after = [ "network-online.target" "scion-dispatcher.service" ];
> +      wants = [ "network-online.target" "scion-dispatcher.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "simple";
> +        Group = if (config.services.scion.scion-dispatcher.enable == true) then "scion" else null;
> +        ExecStart = "${pkgs.scion}/bin/scion-control --config ${configFile}";

If we now want to put it in /etc, we need to give it a folder and a name, which doesn't mean anything in the context of how we're using it (just passing arguments via an attrset).
