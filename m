From: "simonzkl" <simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CoreFoundation.tbd hook breaks darwin -> non-darwin cross-compilation
Date: Wed, 17 Jan 2024 15:19:50 +0000
Message-ID: <278348.c1896030226@nixpkgs.nixlore.dev>
In-Reply-To: <278348@nixpkgs.nixlore.dev>
References: <278348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278348#issuecomment-1896030226
X-GitHub-Login: simonzkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to work around this issue so I quickly hacked together this hook:
```nix
makeSetupHook { name = "fixCoreFoundationCrossHook"; }
  (writeScript "fixCoreFoundationCrossHook" ''
    fixCoreFoundationCross() {
      local old_ldflags=($NIX_LDFLAGS)
      local new_ldflags=()

      local old_cflags_compile=($NIX_CFLAGS_COMPILE)
      local new_cflags_compile=()

      for flag in "''${old_cflags_compile[@]}"; do
        if [[ "$flag" != -F*/Library/Frameworks* ]]; then
          new_cflags_compile+=("$flag")
        fi
      done

      for flag in "''${old_ldflags[@]}"; do
        if [[ "$flag" != *CoreFoundation.tbd* ]]; then
          new_ldflags+=("$flag")
        fi
      done

      NIX_LDFLAGS="''${new_ldflags[@]}"
      NIX_CFLAGS_COMPILE="''${new_cflags_compile[@]}"
    }

    postConfigureHooks+=(fixCoreFoundationCross)
  '');
```

I load this only when cross-compiling from Darwin.
