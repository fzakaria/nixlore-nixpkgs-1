From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Wed, 26 Feb 2025 04:04:53 +0000
Message-ID: <385143.rc1970872668@nixpkgs.nixlore.dev>
In-Reply-To: <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r1970872668
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -1,12 +1,81 @@
> [...]
> +
> +    ${lib.concatMapStrings (file: ''
> +      if [ "$build_succeeded" != "true" ]; then
> +        mv ${file}.old ${file}
> +      else
> +        rm -f ${file}.old
> +      fi
> +    '') (map desyncFile (lib.attrNames cfg.desync))}

It'd be nice to factor out the `if` condition, such that it isn't repeated for each desync file.

E.g. using a bash function:
```sh
# Either clean up the .old files, or recover from them
if [ "$build_succeeded" != "true" ]; then
  cleanup() {
    mv "$1.old" "$1"
  }
else
  cleanup() {
    rm -f "$1.old"
  }
fi
```

```nix
lib.concatMapStringsSep "\n"
  (name: "cleanup ${desyncFile name}")
  (builtins.attrNames cfg.desync)
```
