From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Loki service wait for network-online.target
Date: Fri, 01 Nov 2024 15:41:31 +0000
Message-ID: <352485.rc1825971618@nixpkgs.nixlore.dev>
In-Reply-To: <352485.patch.1ea66dd91947@nixpkgs.nixlore.dev>
References: <352485@nixpkgs.nixlore.dev> <352485.patch.1ea66dd91947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352485#discussion_r1825971618
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/loki.nix b/nixos/modules/services/monitoring/loki.nix
> @@ -94,7 +94,8 @@ in {
>      systemd.services.loki = {
>        description = "Loki Service Daemon";
>        wantedBy = [ "multi-user.target" ];
> -      after = [ "network.target" ];
> +      wants = [ "network-online.target" ];
> +      after = [ "network.target" "network-online.target" ];

Hmm, does this even need `network.target`? If you're after `network-online.target`, you're also after `network.target`. And I don't see why the latter is even needed here, it only means that the network stack is started (and doesn't say anything about actual ifs being up).
