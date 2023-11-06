From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Mon, 06 Nov 2023 18:21:15 +0000
Message-ID: <265783.rc1383779187@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1383768939@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1383768939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1383779187
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,339 @@
> [...]
> +        timerConfig = {
> +          OnCalendar = cfg.sync.interval;
> +          Unit = "${cfg.user}.service";
> +          Persistent = true;
> +        };
> +      };
> +
> +      services."${cfg.user}" = {

That is probally just habit now for me, I think I started doping this because I had to create a large amount of services and timers and it seemed the easiest, I presume switchign it out for the pname or ``bwdc`` would work?
