From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Replace simple activationScripts
Date: Tue, 24 Oct 2023 22:09:33 +0000
Message-ID: <263203.rc1370867136@nixpkgs.nixlore.dev>
In-Reply-To: <263203.patch.d300940637a7@nixpkgs.nixlore.dev>
References: <263203@nixpkgs.nixlore.dev> <263203.patch.d300940637a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263203#discussion_r1370867136
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -1406,11 +1406,12 @@ in
> [...]
> -      optionalString (cfg.domain != null) ''
> -        domainname "${cfg.domain}"
> -      '';
> +    systemd.services.domainname = lib.mkIf (cfg.domain != null) {
> +      wantedBy = [ "sysinit.target" ];
> +      before = [ "sysinit.target" ];
> +      unitConfig.DefaultDependencies = false;
> +      script = ''domainname "${cfg.domain}"'';

We can avoid the indirection of a shell here by using `serviceConfig.ExecStart`.
