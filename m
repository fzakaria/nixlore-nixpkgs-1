From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Fri, 13 Sep 2024 11:53:54 +0000
Message-ID: <332699.rc1758726940@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1757110261@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1757110261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1758726940
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/libeufin/nexus.nix b/nixos/modules/services/libeufin/nexus.nix
> @@ -0,0 +1,172 @@
> [...]
> +      {
> +        ${serviceName} = {
> +          serviceConfig = {
> +            DynamicUser = true;
> +            User = serviceName;
> +            ExecStart = "${nexusExe} serve -c ${configFile}" + lib.optionalString this.debug " -L debug";
> +            StateDirectory = serviceName;
> +            ReadWritePaths = [ "/var/lib/${serviceName}" ];

> You'd have to ensure it's created though.

I think this is already handled by systemd.
