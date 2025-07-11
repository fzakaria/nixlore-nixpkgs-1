From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/17]_clickhouse:_25.3.5.42_=E2=86=92_25.7.4.11?=
Date: Fri, 11 Jul 2025 13:40:37 +0000
Message-ID: <423835.rc2200780827@nixpkgs.nixlore.dev>
In-Reply-To: <423835.patch.02419e28958f@nixpkgs.nixlore.dev>
References: <423835@nixpkgs.nixlore.dev> <423835.patch.02419e28958f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423835#discussion_r2200780827
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
> @@ -0,0 +1,185 @@
> [...]
> +    ''
> +    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      sed -i 's|gfind|find|' cmake/tools.cmake
> +      sed -i 's|ggrep|grep|' cmake/tools.cmake
> +
> +      # Make sure Darwin invokes lld.ld64 not lld.
> +      substituteInPlace cmake/tools.cmake \
> +        --replace '--ld-path=''${LLD_PATH}' '-fuse-ld=lld'

```suggestion
        --replace-fail '--ld-path=''${LLD_PATH}' '-fuse-ld=lld'
```
