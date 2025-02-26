From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Wed, 26 Feb 2025 03:57:07 +0000
Message-ID: <385143.rc1970864316@nixpkgs.nixlore.dev>
In-Reply-To: <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r1970864316
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -174,6 +252,233 @@ in
> [...]
> +
> +                    # Write the result in `$out` if this passed
> +                    cat - > "$out" <<EOF
> +                    {
> +                      desyncAge = 0;
> +                      path = builtins.toPath ${
> +                        # Convert the now-validated path into an absolute path in the store, then into a string
> +                        lib.strings.escapeNixString (builtins.path { path = config.defaultPath; })

Is using a context-string equivalent to `builtins.path`?

```suggestion
                        lib.strings.escapeNixString "${config.defaultPath}")
```

(unlike `builtins.toString`, using string interpolation on a path-value will cause it to be persisted to the nix store)
