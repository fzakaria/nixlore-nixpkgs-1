From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Thu, 12 Sep 2024 15:28:09 +0000
Message-ID: <332699.rc1757110261@nixpkgs.nixlore.dev>
In-Reply-To: <332699.r2300658126@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.r2300658126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1757110261
X-GitHub-Login: asymmetric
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

Would it make sense to make this configurable as a `dataDir` option, instead of hard-coding `/var/lib`? See e.g. the [synapse](
https://github.com/NixOS/nixpkgs/tree/717ca7bea5dc1017be222fbba349931b4286786d/nixos/modules/services/matrix/synapse.nix#L1235) moduie. You'd have to ensure it's created though.
