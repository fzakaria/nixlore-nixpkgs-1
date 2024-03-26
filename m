From: "aou" <aou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/buildbot: add environmentFiles option
Date: Tue, 26 Mar 2024 19:22:36 +0000
Message-ID: <298693.rc1539969923@nixpkgs.nixlore.dev>
In-Reply-To: <298693.rc1539700823@nixpkgs.nixlore.dev>
References: <298693@nixpkgs.nixlore.dev> <298693.rc1539700823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298693#discussion_r1539969923
X-GitHub-Login: aou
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

@Mic92 do you do something special in serviceConfig.LoadCredential around file mode? I run into an error where buildbot complains the permissions are too open, with the following config:

```
  services.buildbot-master = {
    enable = true;
    masterCfg = ./master.cfg;
  };

  systemd.services.buildbot-master.serviceConfig.LoadCredential = [
    "worker01-password:${config.sops.secrets.buildbot-worker01-password.path}"
  ];
```
and in master.cfg reading the secret file as:
```python
c['workers'] = [worker.Worker("worker01", read_secret_file("worker01-password"))]
```

```
Mar 26 12:20:20 boulder twistd[2952001]: 2024-03-26T12:20:20-0700 [-] Configuration Errors:
Mar 26 12:20:20 boulder twistd[2952001]: 2024-03-26T12:20:20-0700 [-]   Permissions 0o440 on file worker01-password are too open. It is required that your secret files are NOT accessible by others!
```
