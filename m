From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixseparatedebuginfod: init at 0.3.0, plus module and nixos test
Date: Mon, 01 Jan 2024 07:24:41 +0000
Message-ID: <271030.rc1438976005@nixpkgs.nixlore.dev>
In-Reply-To: <271030.patch.dece72548ee0@nixpkgs.nixlore.dev>
References: <271030@nixpkgs.nixlore.dev> <271030.patch.dece72548ee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271030#discussion_r1438976005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/nixseparatedebuginfod.nix b/nixos/modules/services/development/nixseparatedebuginfod.nix
> @@ -0,0 +1,105 @@
> [...]
> +      wants = [ "nix-daemon.service" ];
> +      after = [ "nix-daemon.service" ];
> +      path = [ cfg.nixPackage ];
> +      serviceConfig = {
> +        ExecStart = [ "${pkgs.nixseparatedebuginfod}/bin/nixseparatedebuginfod -l ${url}" ];
> +        Restart = "on-failure";
> +        CacheDirectory = "nixseparatedebuginfod";
> +        # nix does not like DynamicUsers in allowed-users

I think this works somewhat reliable when the service in question is started before the nix-daemon is started because otherwise the user does not exist. That does not seem to be possible here and I totally understand the sentiment, too.
