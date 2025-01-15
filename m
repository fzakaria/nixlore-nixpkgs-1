From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vencloud: init at 0.0.1; nixos/vencloud: init
Date: Wed, 15 Jan 2025 20:43:44 +0000
Message-ID: <374132.rc1917310504@nixpkgs.nixlore.dev>
In-Reply-To: <374132.patch.6e0fd81fa7c9@nixpkgs.nixlore.dev>
References: <374132@nixpkgs.nixlore.dev> <374132.patch.6e0fd81fa7c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374132#discussion_r1917310504
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/vencloud.nix b/nixos/modules/services/web-servers/vencloud.nix
> @@ -0,0 +1,100 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +
> +      environment = cfg.settings;
> +      serviceConfig = {
> +        DynamicUser = true;
> +        Restart = "always";
> +        ExecStart = "${cfg.package}/bin/backend";

```suggestion
        ExecStart = lib.getExe cfg.package;
```
Can also do this now with mainProgram set
