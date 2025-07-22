From: "Stef-DP" <Stef-DP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ntfy-sh: Add options for secrets files
Date: Tue, 22 Jul 2025 10:38:44 +0000
Message-ID: <352461.c3102171285@nixpkgs.nixlore.dev>
In-Reply-To: <352461@nixpkgs.nixlore.dev>
References: <352461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352461#issuecomment-3102171285
X-GitHub-Login: Stef-DP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The way I do this is to use environment variables. Read this page for an explanation: [docs.ntfy.sh/config](https://docs.ntfy.sh/config/). You can just enter your secrets in an encrypted file and use something like this to feed them to ntfy:
> 
> ```
> systemd.services.ntfy-sh.serviceConfig.EnvironmentFile = config.age.secrets.ntfy_secrets.path;
> ```

i tried to use 
```nix
modules.common.sops.secrets.ntfy-env.path = "/var/secrets/ntfy-env";
systemd.services.ntfy-sh.serviceConfig.EnvironmentFile = "/var/secrets/ntfy-env";
```
but i get an error `error: access to absolute path '/var' is forbidden in pure evaluation mode`
(`/var/secrets/xxx` as `EnvironmentFile' in other systemd services works fine, only ntfy gives this error)
