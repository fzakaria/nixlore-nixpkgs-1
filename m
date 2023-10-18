From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] homeassistant-satellite: init at 2.3.0
Date: Wed, 18 Oct 2023 23:44:13 +0000
Message-ID: <261931.rc1364696692@nixpkgs.nixlore.dev>
In-Reply-To: <261931.patch.95856e526efd@nixpkgs.nixlore.dev>
References: <261931@nixpkgs.nixlore.dev> <261931.patch.95856e526efd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261931#discussion_r1364696692
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/homeassistant-satellite.nix b/nixos/modules/services/home-automation/homeassistant-satellite.nix
> @@ -0,0 +1,149 @@
> [...]
> +  package = cfg.package.overridePythonAttrs (oldAttrs: {
> +    propagatedBuildInputs = oldAttrs.propagatedBuildInputs ++
> +      (if cfg.vad == "webrtcvad" then
> +        cfg.package.optional-dependencies.webrtc
> +      else if cfg.vad == "silero" then
> +        cfg.package.optional-dependencies.silerovad
> +      else []);
> +  });

Needs to take pulseaudio dependencies into account, when ducking is configured.
