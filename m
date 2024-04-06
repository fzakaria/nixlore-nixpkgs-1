From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dwarf-fortress: update to 50
Date: Sat, 06 Apr 2024 10:16:03 +0000
Message-ID: <300402.rc1554561983@nixpkgs.nixlore.dev>
In-Reply-To: <300402.patch.91899502a0d7@nixpkgs.nixlore.dev>
References: <300402@nixpkgs.nixlore.dev> <300402.patch.91899502a0d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300402#discussion_r1554561983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/wrapper/default.nix b/pkgs/games/dwarf-fortress/wrapper/default.nix
> @@ -185,7 +192,35 @@ stdenv.mkDerivation {
> [...]
> +  in
> +  ''
> +    export HOME="$(mktemp -dt dwarf-fortress.XXXXXX)"
> +  '' + lib.optionalString enableDFHack ''
> +    expect ${dfHackExpectScript}
> +  '' + ''
> +    expect ${vanillaExpectScript}
> +  '' + ''

```suggestion
    expect ${if enableDFHack then dfHackExpectScript else vanillaExpectScript}
```
