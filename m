From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zapret: init
Date: Thu, 10 Oct 2024 22:02:26 +0000
Message-ID: <347805.rc1796146677@nixpkgs.nixlore.dev>
In-Reply-To: <347805.rc1796145585@nixpkgs.nixlore.dev>
References: <347805@nixpkgs.nixlore.dev> <347805.rc1796145585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347805#discussion_r1796146677
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zapret.nix b/nixos/modules/services/networking/zapret.nix
> @@ -0,0 +1,140 @@
> [...]
> +          description = "DPI bypass service.";
> +          wantedBy = [ "multi-user.target" ];
> +          after = [ "network.target" ];
> +          serviceConfig = {
> +            ExecStart = "${cfg.package}/bin/nfqws --pidfile=/run/nfqws.pid ${lib.concatStringsSep " " cfg.params} ${whitelist} ${blacklist} --qnum=${toString cfg.qnum}";
> +            Type = "simple";
> +            PIDFile = "/run/nfqws.pid";
> +            ExecReload = "/bin/kill -HUP $MAINPID";

Oopsie! Thank you very much, this is a blunder :D
