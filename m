From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wild: init at 0.5.0
Date: Mon, 02 Jun 2025 02:38:59 +0000
Message-ID: <412558.rc2119894776@nixpkgs.nixlore.dev>
In-Reply-To: <412558.rc2119876903@nixpkgs.nixlore.dev>
References: <412558@nixpkgs.nixlore.dev> <412558.rc2119876903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412558#discussion_r2119894776
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wild/package.nix b/pkgs/by-name/wi/wild/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = "wild";
> +    tag = finalAttrs.version;
> +    hash = "sha256-tVGvSd4aege3xz/CrEl98AwuEJlsM3nVVG0urTSajFQ=";
> +  };
> +
> +  cargoHash = "sha256-dXIYJfjz6okiLJuX4ZHu0Ft2/9XDjCrvvl/eqeuvBkU=";
> +
> +  # Integration tests need lld

After adding lld (and clang since it seems to want that), a lot of integration tests fail due to DT_RUNPATH:
```
wild> ---- integration_test::program_name_53___shared_priority_c__ stdout ----
wild> wild: /build/source/wild/tests/build/shared-priority-1.shared-first-archive-not-loaded-host-243fe7ffe7304bde.wild.so
wild> ld: /build/source/wild/tests/build/shared-priority-1.shared-first-archive-not-loaded-host-243fe7ffe7304bde.ld.so
wild> .dynamic.DT_RUNPATH
wild>   wild
wild>   ld /nix/store/83mx816afjxxc718dh66f5dbrzv2s7mz-wild-0.5.0/lib
wild>
wild>
wild> Error: Validation failed.
```
Some tests seem to rely on compiling test binaries at runtime, and those either lack libstdc++ or are missing libc.
However I was able to build GNU hello with --ld-path=wild set with a stdenv adapter just fine. See https://gist.github.com/theoparis/c290bdc071de670ffefa2683c73d13c9
