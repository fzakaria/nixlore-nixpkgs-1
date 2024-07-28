From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ersatztv: init at 0.8.7-beta; nixos/ersatztv init module
Date: Sun, 28 Jul 2024 23:07:40 +0000
Message-ID: <330706.rc1694354874@nixpkgs.nixlore.dev>
In-Reply-To: <330706.patch.cad57c2f18f1@nixpkgs.nixlore.dev>
References: <330706@nixpkgs.nixlore.dev> <330706.patch.cad57c2f18f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330706#discussion_r1694354874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ersatztv.nix b/nixos/modules/services/misc/ersatztv.nix
> @@ -0,0 +1,126 @@
> [...]
> +          ExecStart = "${getExe cfg.package}";
> +          Restart = "on-failure";
> +        };
> +
> +        environment = {
> +          ETV_CONFIG_FOLDER = "${cfg.configDir}";
> +          ETV_TRANSCODE_FOLDER = "${cfg.transcodeDir}";
> +          ETV_BASE_URL = "${cfg.baseUrl}";

```suggestion
          ETV_CONFIG_FOLDER = cfg.configDir;
          ETV_TRANSCODE_FOLDER = cfg.transcodeDir;
          ETV_BASE_URL = cfg.baseUrl;
```
