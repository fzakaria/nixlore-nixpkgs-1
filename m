From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Wed, 26 Feb 2025 18:06:45 +0000
Message-ID: <385143.rc1972103534@nixpkgs.nixlore.dev>
In-Reply-To: <385143.rc1970864316@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.rc1970864316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r1972103534
X-GitHub-Login: Ekleog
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

AFAICT here `config.defaultPath`, is actually a string, and not a path. Because that's the way the it's being defined by the module system. Plus it doesn't actually point into the store, but in /nix/var/something/channels directory, IIRC.

So I do need to turn it into a path, so that it gets added (to the store if required and) as a context to the string, I think :)
