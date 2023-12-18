From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-sabnzbd-exporter: use LoadCredential for apiKeyFile
Date: Mon, 18 Dec 2023 13:54:38 +0000
Message-ID: <274543.rc1430172712@nixpkgs.nixlore.dev>
In-Reply-To: <274543.rc1430152389@nixpkgs.nixlore.dev>
References: <274543@nixpkgs.nixlore.dev> <274543.rc1430152389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274543#discussion_r1430172712
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/sabnzbd.nix b/nixos/modules/services/monitoring/prometheus/exporters/sabnzbd.nix
> @@ -30,18 +34,24 @@ in
> [...]
> -        exec ${lib.getExe pkgs.prometheus-sabnzbd-exporter}
> -      '';
> +      script =
> +        let
> +          apiKeys = lib.concatStringsSep "," (builtins.map (cred: "$(cat $CREDENTIALS_DIRECTORY/${cred.name})") credentials);
> +        in
> +        ''
> +          export SABNZBD_APIKEYS="${apiKeys}"

Thank you for the review, I made the change and rebased.
