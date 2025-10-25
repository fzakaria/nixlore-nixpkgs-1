From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Sat, 25 Oct 2025 20:13:43 +0000
Message-ID: <412668.rc2463021233@nixpkgs.nixlore.dev>
In-Reply-To: <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev> <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2463021233
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -0,0 +1,188 @@
> [...]
> +    };
> +    systemd.services.librechat = {
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "tmpfiles.target" ];
> +      description = "Open-source app for all your AI conversations, fully customizable and compatible with any AI provider";
> +      environment = cfg.env // {
> +        CONFIG_PATH = configFile;
> +        PORT = builtins.toString cfg.port;

What about moving the port into `services.librechat.env`? It's possible that people look at the upstream docs, define it there, then realize it is overwritten by `services.librechat.port`. I think that would also look nicer. See below for an implementation.


```suggestion
```
