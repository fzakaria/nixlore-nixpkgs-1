From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tlsrouter: init
Date: Sun, 27 Sep 2026 14:39:11 +0000
Message-ID: <390619.rc4115734770@nixpkgs.nixlore.dev>
In-Reply-To: <390619.patch.1275cec70089@nixpkgs.nixlore.dev>
References: <390619@nixpkgs.nixlore.dev> <390619.patch.1275cec70089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390619#discussion_r4115734770
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tlsrouter.nix b/nixos/modules/services/networking/tlsrouter.nix
> @@ -0,0 +1,105 @@
> [...]
> +        PermissionsStartOnly = true;
> +        LimitNPROC = 512;
> +        LimitNOFILE = 1048576;
> +        CapabilityBoundingSet = "cap_net_bind_service";
> +        AmbientCapabilities = "cap_net_bind_service";
> +        NoNewPrivileges = true;
> +        DynamicUser = true;
> +        ExecStart = "${getBin cfg.package}/bin/tlsrouter -conf ${configFile} -listen ${cfg.listen} -hello-timeout ${cfg.helloTimeout}";

```suggestion
        ExecStart = "${getExe cfg.package} -conf ${configFile} -listen ${cfg.listen} -hello-timeout ${cfg.helloTimeout}";
```
