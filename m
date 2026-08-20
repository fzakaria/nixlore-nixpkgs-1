From: "iskhakovt" <iskhakovt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/stash: multiple bugs in module
Date: Thu, 20 Aug 2026 10:52:37 +0000
Message-ID: <380282.c5354897981@nixpkgs.nixlore.dev>
In-Reply-To: <380282@nixpkgs.nixlore.dev>
References: <380282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380282#issuecomment-5354897981
X-GitHub-Login: iskhakovt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still present on **nixpkgs 26.05** and on current **nixos-unstable** (`e72e4f299401`), ~18 months after this was filed. Confirming with a minimal reproduction since the issue went stale with no comments.

### Reproduction
```nix
{
  services.stash.enable = true;
  services.stash.jwtSecretKeyFile = "/run/secrets/jwt";      # mandatory, types.path
  services.stash.sessionStoreKeyFile = "/run/secrets/session"; # mandatory, types.path
  # username / passwordFile left at their documented `null` defaults
}
```
```
error:
       … while evaluating the option `systemd.services.stash.serviceConfig':
       … while evaluating definitions from `.../nixos/modules/services/web-apps/stash.nix':
       error: cannot coerce null to a string: null
```
It fails at **eval** time, not activation, so there is no way to work around it in configuration.

### Cause

`ExecStartPre` interpolates `passwordFile` unconditionally:
```nix
password=$(< ${cfg.passwordFile}) \
jwtSecretKeyFile=$(< ${cfg.jwtSecretKeyFile}) \
sessionStoreKeyFile=$(< ${cfg.sessionStoreKeyFile}) \
```
`jwtSecretKeyFile` and `sessionStoreKeyFile` are `types.path` with no default, so they are always set. `passwordFile` is `types.nullOr types.path` with `default = null`, and `${...}` on it is what throws.

This directly contradicts the module's own assertion two hundred lines up:

> `You must set either both username and password, or neither.` — stash.nix#L472

The "or neither" branch passes the assertion and then fails to evaluate. The generator immediately below already handles an empty password gracefully:
```nix
strenv(password) as $password |
with(select($password != ""); .password = $password)
```
so the shell line appears to be the only thing that needs to tolerate the null — e.g. `password=${lib.optionalString (cfg.passwordFile != null) "$(< ${cfg.passwordFile})"}`, or dropping the `env` assignment entirely when it is null.

### Why it matters beyond the default case

Running Stash without credentials is a legitimate configuration when it sits behind an authenticating reverse proxy — Stash supports it, guarded by its own tripwire plus `dangerous_allow_public_without_auth`, and `trustedProxies` already defaults to private IPs. At present the module cannot express that at all, so a proxy-authenticated deployment is forced to carry a password it never uses.

Happy to open a PR if a maintainer confirms the preferred shape. cc @DrakeTDL
