From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Fri, 18 Apr 2025 18:04:53 +0000
Message-ID: <399627.rc2050950118@nixpkgs.nixlore.dev>
In-Reply-To: <399627.patch.d237673ba4c2@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev> <399627.patch.d237673ba4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#discussion_r2050950118
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/livekit.nix b/nixos/modules/services/networking/livekit.nix
> @@ -0,0 +1,130 @@
> [...]
> +
> +    environmentFile = lib.mkOption {
> +      type = lib.types.path;
> +      description = ''
> +        LiveKit key file, with syntax `LIVEKIT_KEYS=\"key: secret\"`
> +        The key and secret are used by other clients or services to connect to your Livekit instance.
> +      '';
> +    };

```suggestion
    environmentFile = lib.mkOption {
      type = with lib.types; nullOr path;
      description = ''
        Path to a file with environment variables passed to the livekit-server process.
      '';
    };
```

We should use the `--key-file` parameter instead to pass the dedicated secret file in and change this option to become an escape hatch.

We should then use the `LoadCredential=` interface of systemd to safely provide the secret file to the systemd unit.

```nix
  LoadCredential = [ "livekit-secrets:${cfg.keyFile}" ];
  ExecStart = utils.escapeSystemdExecArgs ([
    # abbreviated.
    "--keys-file=/run/credentials/livekit.service/livekit-secrets"
  ] ...);
```

Normally we would use `$CREDENTIALS_DIRECTORY`, but `escapeSystemdExecArgs` escapes that, so we are using the path directly like that.

The option description should reflect how to generate the key file, namely:

```shell
$ livekit-server generate-keys
API Key:  APIvVUvhaMt8y7m
API Secret:  Fsk5UzbapJgbqej3evrjoVZl7Xor1ZiAXi2sTxpCS7o
```
