From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/buildbot: add environmentFiles option
Date: Tue, 26 Mar 2024 16:35:49 +0000
Message-ID: <298693.rc1539700823@nixpkgs.nixlore.dev>
In-Reply-To: <298693.patch.de8859abec6d@nixpkgs.nixlore.dev>
References: <298693@nixpkgs.nixlore.dev> <298693.patch.de8859abec6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298693#discussion_r1539700823
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/buildbot/master.nix b/nixos/modules/services/continuous-integration/buildbot/master.nix
> @@ -247,6 +247,18 @@ in {
> [...]
> +      environmentFiles = mkOption {
> +        type = types.listOf types.path;
> +        default = [];
> +        example = [ "/run/secrets/buildbot-master" ];
> +        description = lib.mdDoc ''
> +          File to load as environment file. Environment variables from this file
> +          will be interpolated into the config file using envsubst with this
> +          syntax: `$ENVIRONMENT` or `''${VARIABLE}`.

Mhm. I got one problem with that `master.cfg` contains python code and `{FOO}` is also a valid and common python construct. Given that we have python, Is `serviceConfig.LoadCredential` not enough?

In buildbot-nix, I hook up buildbot's secret engine with systemd's `LoadCredential` like this:

```
secrets.SecretInAFile(dirname=os.environ["CREDENTIALS_DIRECTORY"])
config["secretsProviders"].append(systemd_secrets)
```

For thinks like worker passwords, I use this:

```
def read_secret_file(secret_name: str) -> str:
    directory = os.environ.get("CREDENTIALS_DIRECTORY")
    if directory is None:
        print("directory not set", file=sys.stderr)
        sys.exit(1)
    return Path(directory).joinpath(secret_name).read_text().rstrip()
```

The advantage is that environment variables are not accidentally leaked to child processes as easy through environment variables and we don't perform sneaky text replacements. Furthermore we can also have secrets that contain binary as we are not limited to text.
