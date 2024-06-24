From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openpgp-ca: init at 0.13.1
Date: Mon, 24 Jun 2024 12:30:22 +0000
Message-ID: <320522.rc1650951916@nixpkgs.nixlore.dev>
In-Reply-To: <320522.patch.e23711c39379@nixpkgs.nixlore.dev>
References: <320522@nixpkgs.nixlore.dev> <320522.patch.e23711c39379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320522#discussion_r1650951916
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openpgp-ca/package.nix b/pkgs/by-name/op/openpgp-ca/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +    sqlite
> +    pcsclite
> +    nettle
> +  ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ Security SystemConfiguration ]);

```suggestion
  ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ PCSC Security SystemConfiguration ]);
```

```
"SystemConfiguration" "-framework" "Security" "-framework" "PCSC" "-lsqlite3" "-lnettle" "-lhogweed" "-lgmp" "-framework" "CoreFoundation" "-liconv" "-lSystem" "-lc" "-lm" "-L" "/nix/store/0wca55fjp5fdqb03s44crmrpxpfd7llr-rustc-1.78.0/lib/rustlib/x86_64-apple-darwin/lib" "-o" "/private/tmp/nix-build-openpgp-ca-0.13.1.drv-0/source/target/x86_64-apple-darwin/release/deps/openpgp_ca_restd-777c205293197d41" "-Wl,-dead_strip" "-nodefaultlibs" "/private/tmp/nix-build-openpgp-ca-0.13.1.drv-0/source/target/x86_64-apple-darwin/release/deps/openpgp_ca_restd_audit_data.o" "-Wl,-u,_AUDITABLE_VERSION_INFO"
  = note: ld: framework not found PCSC
          clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
          
error: could not compile `openpgp-ca-restd` (bin "openpgp-ca-restd") due to 1 previous error
error: builder for '/nix/store/r9lxcnwc9k6jkvk75wbr46mpmyjh4xp5-openpgp-ca-0.13.1.drv' failed with exit code 101;
```
