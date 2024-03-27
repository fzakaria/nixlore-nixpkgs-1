From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Wed, 27 Mar 2024 22:43:17 +0000
Message-ID: <296718.rc1542123383@nixpkgs.nixlore.dev>
In-Reply-To: <296718.patch.5effc7956aca@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.patch.5effc7956aca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1542123383
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix
> @@ -0,0 +1,210 @@
> [...]
> +  fullDataDir = "/var/lib/${cfg.dataDir}";
> +  relativeDataDir = cfg.dataDir;
> +  pkg = cfg.package;
> +  registrationFile = "${fullDataDir}/meta-registration.yaml";
> +  settingsFormat = pkgs.formats.yaml {};
> +  settingsFile = "${fullDataDir}/config.yaml";
> +  settingsFileUnsubstituted =
> +    settingsFormat.generate "mautrix-meta-config.yaml" cfg.settings;

```suggestion
  settingsFileUnsubstituted = settingsFormat.generate "mautrix-meta-config.yaml" cfg.settings;
```
