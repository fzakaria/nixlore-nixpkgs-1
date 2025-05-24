From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Sat, 24 May 2025 23:06:01 +0000
Message-ID: <385143.rc2106008402@nixpkgs.nixlore.dev>
In-Reply-To: <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r2106008402
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -184,6 +265,255 @@ in
> [...]
> +
> +                    # Write the result in `$out` if this passed
> +                    cat - > "$out" <<EOF
> +                    {
> +                      desyncAge = 0;
> +                      path = builtins.toPath ${
> +                        # Convert the now-validated path into an absolute path in the store, then into a string
> +                        lib.strings.escapeNixString (builtins.path { path = config.defaultPath; })

Or here, maybe?
