From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packetry: init at 0.4.0
Date: Sun, 27 Oct 2024 22:24:43 +0000
Message-ID: <351392.rc1818195263@nixpkgs.nixlore.dev>
In-Reply-To: <351392.patch.d051f421fb8f@nixpkgs.nixlore.dev>
References: <351392@nixpkgs.nixlore.dev> <351392.patch.d051f421fb8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351392#discussion_r1818195263
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packetry/package.nix b/pkgs/by-name/pa/packetry/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +      pango
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk_11_0.frameworks.AppKit
> +    ];
> +
> +  # Tests need a display to run
> +  doCheck = false;

```suggestion
  # Disable test_replay tests as they need a gui
  preCheck = ''
    sed -i 's:#\[test\]:#[test] #[ignore]:' src/test_replay.rs
  '';
```

> packetry> Running phase: checkPhase
packetry> Executing cargoCheckHook
packetry> cargoCheckHook flags: -j 12 --profile release --target x86_64-unknown-linux-gnu --offline -- --test-threads=12
packetry>    Compiling libz-sys v1.1.18
packetry>    Compiling libfuzzer-sys v0.4.7
packetry>    Compiling serde_json v1.0.117
packetry>    Compiling ryu v1.0.18
packetry>    Compiling arbitrary v1.3.2
packetry>    Compiling rand_xorshift v0.3.0
packetry>    Compiling libgit2-sys v0.17.0+1.8.1
packetry>    Compiling git2 v0.19.0
packetry>    Compiling built v0.7.4
packetry>    Compiling packetry v0.3.0 (/build/source)
packetry>     Finished `release` profile [optimized] target(s) in 16.76s
packetry>      Running unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/deps/packetry-6df49fed88c4c70e)
packetry> running 14 tests
packetry> test backend::ice40usbtrace::tests::test_header ... ok
packetry> test compact_index::tests::test_byte_width ... ok
packetry> test data_stream::tests::test_data_stream_append ... ok
packetry> test data_stream::tests::test_data_stream_iter ... ok
packetry> test data_stream::tests::test_data_stream_push ... ok
packetry> test test_replay::test_replay ... ignored
packetry> test usb::tests::test_parse_data ... ok
packetry> test usb::tests::test_parse_setup ... ok
packetry> test usb::tests::test_parse_in ... ok
packetry> test usb::tests::test_parse_sof ... ok
packetry> test capture::tests::test_captures ... ok
packetry> test compact_index::tests::test_compact_index ... ok
packetry> test stream::tests::test_stream ... ok
packetry> test index_stream::tests::test_index_stream ... ok
packetry> test result: ok. 13 passed; 0 failed; 1 ignored; 0 measured; 0 filtered out; finished in 1.55s
packetry>      Running unittests src/cli.rs (target/x86_64-unknown-linux-gnu/release/deps/packetry_cli-c8b2008897fa554b)
packetry> running 0 tests
packetry> test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
packetry> Finished cargoCheckHook
