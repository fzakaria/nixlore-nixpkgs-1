From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-sabnzbd-exporter: use LoadCredential for apiKeyFile
Date: Mon, 18 Dec 2023 13:35:52 +0000
Message-ID: <274543.rc1430152389@nixpkgs.nixlore.dev>
In-Reply-To: <274543.patch.6430b7a181dd@nixpkgs.nixlore.dev>
References: <274543@nixpkgs.nixlore.dev> <274543.patch.6430b7a181dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274543#discussion_r1430152389
X-GitHub-Login: WilliButz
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

In case someone else is wondering as well:
For a moment I thought that the secrets need to be passed via environment variable in an unordered list, because it looked like there is no relation between the API keys and the server URLs. I assumed that it would be preferable to use a single user-provided `EnvironmentFile` (**systemd.exec(5)**) instead.
But after looking at [the exporter's docs](https://github.com/msroest/sabnzbd_exporter/blob/0.1.70/README.md#runningdeveloping), I saw that API keys and URLs are matched by their respective position in the env vars.

The only remaining thing I see would be to replace `$(cat /path/to/file)` with `$(< /path/to/file)` in the script, letting the shell do the reading instead of forking to coreutils like:
`apiKeys = lib.concatMapStringsSep "," (cred: "$(<$CREDENTIALS_DIRECTORY/${cred.name}") credentials`
