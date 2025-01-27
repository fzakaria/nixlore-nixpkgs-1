From: "omares" <omares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/recyclarr: init module
Date: Mon, 27 Jan 2025 20:16:33 +0000
Message-ID: <374070.rc1931134095@nixpkgs.nixlore.dev>
In-Reply-To: <374070.rc1923012445@nixpkgs.nixlore.dev>
References: <374070@nixpkgs.nixlore.dev> <374070.rc1923012445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374070#discussion_r1931134095
X-GitHub-Login: omares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/recyclarr.nix b/nixos/modules/services/misc/recyclarr.nix
> @@ -0,0 +1,141 @@
> [...]
> +    systemd.tmpfiles.rules = [
> +      "d ${cfg.workingDir} 0750 ${cfg.user} ${cfg.group} -"
> +    ];
> +
> +    systemd.services.recyclarr = {
> +      description = "Recyclarr Service";
> +      after = [ "network.target" ];
> +      path = [ cfg.package ];

No, it was remnant before using `lib.getExe`.
