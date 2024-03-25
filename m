From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scion: init
Date: Mon, 25 Mar 2024 17:02:04 +0000
Message-ID: <298737.rc1537926978@nixpkgs.nixlore.dev>
In-Reply-To: <298737.rc1536931295@nixpkgs.nixlore.dev>
References: <298737@nixpkgs.nixlore.dev> <298737.rc1536931295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298737#discussion_r1537926978
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/scion/scion-dispatcher.nix b/nixos/modules/services/networking/scion/scion-dispatcher.nix
> @@ -0,0 +1,73 @@
> [...]
> +    '';
> +
> +    systemd.services.scion-dispatcher = {
> +      description = "SCION Dispatcher";
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {

I've resolved this in the latest commit, and also added a feature to the VM test to test for robustness of restarting the dispatcher
