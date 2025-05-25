From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Sun, 25 May 2025 07:34:26 +0000
Message-ID: <385143.rc2106113641@nixpkgs.nixlore.dev>
In-Reply-To: <385143.rc2106007821@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.rc2106007821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r2106113641
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -184,6 +265,255 @@ in
> [...]
> +                    ''}
> +
> +                    if readlink -f ${lib.strings.escapeShellArg config.path} | grep -E '^/nix/store/'; then
> +                      # Write the result in `$out` if this passed
> +                      cat - > "$out" <<EOF
> +                    {
> +                      desyncAge = ${toString (config.desyncAge + 1)};
> +                      path = builtins.toPath ${lib.strings.escapeNixString config.path};

`defaultPath` defaults to
```nix
options.defaultPath = lib.mkOption {
                default = modulesPath + "/../..";
```

So I don't think it could end in a trailing slash? And same for `path`, that can only be set to `defaultPath` without actually running the systemd service.

TBH my guess strongly falls on `/foo/${bar}.nix` to be wrongly parse on the CI job, probably due to the variable substitution that'd be interpreted as an end-of-string as a bug, hence my thoughts of ignoring the failure
