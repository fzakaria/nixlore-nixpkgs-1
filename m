From: "igor-ramazanov" <igor-ramazanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/headplane: init module, 0.6.1
Date: Tue, 20 Jan 2026 18:37:16 +0000
Message-ID: <398667.rc2709618698@nixpkgs.nixlore.dev>
In-Reply-To: <398667.rc2589676281@nixpkgs.nixlore.dev>
References: <398667@nixpkgs.nixlore.dev> <398667.rc2589676281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2709618698
X-GitHub-Login: igor-ramazanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headplane.nix b/nixos/modules/services/networking/headplane.nix
> @@ -0,0 +1,441 @@
> [...]
> +    {
> +      path = [
> +        "integration"
> +        "agent"
> +      ];
> +      update = old: filterAttrs (key: value: key != "package") old;
> +    }
> +  ] settingsWithAgentExecutablePath;

Found out removing `null`s is still needed, and it also breaks with `services.headplane.settings.headscale.config_strict: true`, but I guess this is expected.

https://github.com/NixOS/nixpkgs/pull/398667#discussion_r2566379936
