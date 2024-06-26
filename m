From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boulder: 2022-09-29 -> 2024-06-17a
Date: Wed, 26 Jun 2024 08:39:33 +0000
Message-ID: <322421.rc1654387355@nixpkgs.nixlore.dev>
In-Reply-To: <322421.patch.4553926f17e9@nixpkgs.nixlore.dev>
References: <322421@nixpkgs.nixlore.dev> <322421.patch.4553926f17e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322421#discussion_r1654387355
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/boulder/default.nix b/pkgs/tools/admin/boulder/default.nix
> @@ -1,50 +1,152 @@
> [...]
>      ldflags+=" -X \"github.com/letsencrypt/boulder/core.BuildTime=$(date -u -d @0)\""
>    '';
>  
>    preCheck = ''
>      # Test all targets.
>      unset subPackages
>  
> +    # Skip tests that fail.

This is just too much to maintain. Maybe you can skip individual tests by setting something like `-skip '<regexp>'` to `$GOFLAGS` in [the check phase](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/module.nix#L292).

Something like:
```nix
preCheck = ''
  unset subPackages
  export GOFLAGS="''${GOFLAGS:--skip 'TestRedis.*|TestUpdate'}"
''
```
But that also is going to be a looong list...
