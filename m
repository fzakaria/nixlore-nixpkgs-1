From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlTestHook: add sandbox profile for Darwin
Date: Fri, 21 Feb 2025 07:28:33 +0000
Message-ID: <383377.rc1965000515@nixpkgs.nixlore.dev>
In-Reply-To: <383377.rc1961718290@nixpkgs.nixlore.dev>
References: <383377@nixpkgs.nixlore.dev> <383377.rc1961718290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383377#discussion_r1965000515
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/postgresqlTestHook/package.nix b/pkgs/by-name/po/postgresqlTestHook/package.nix
> @@ -1,8 +1,18 @@
> [...]
>      simple = callPackage ./test.nix { };
>    };
> -} ./postgresql-test-hook.sh
> +} ./postgresql-test-hook.sh).overrideAttrs
> +  # For shared memory on Darwin.
> +  # TODO: perhaps always use mmap? I assume it should be available in sandbox.
> +  # https://www.postgresql.org/docs/current/runtime-config-resource.html#GUC-SHARED-MEMORY-TYPE
> +  # https://www.postgresql.org/docs/current/runtime-config-resource.html#GUC-DYNAMIC-SHARED-MEMORY-TYPE

- `aarch64-darwin` host
- `sandbox = true` set in `/etc/nix/nix.conf`
- `sudo launchctl kickstart -k system/org.nixos.nix-daemon`
  to restart Nix daemon if `sandbox = true` was not there before
- **Nix 2.18.1**
- I’ve doubled-checked with Nix version 2.24.12 and this seems to be fixed https://github.com/NixOS/nix/pull/10878, but older Nix version still require an explicit sandbox profile.

```
nix build --print-build-logs --no-link --impure --expr 'with import ./. { };
stdenv.mkDerivation {
  name = "postgresql-test-hook-repro";
  dontUnpack = true;
  doCheck = true;
  nativeCheckInputs = [
    postgresqlTestHook
    postgresql
  ];
  installPhase = ''
    runHook preInstall
    mkdir -p "$out"
    runHook postInstall
  '';
}'
```
