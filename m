From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.primp: 0.6.5 -> 0.12.0
Date: Sun, 09 Feb 2025 15:50:56 +0000
Message-ID: <379881.c2646367768@nixpkgs.nixlore.dev>
In-Reply-To: <379881@nixpkgs.nixlore.dev>
References: <379881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379881#issuecomment-2646367768
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good news! I got `python312Packages.primp` to build on `x86_64-linux`.

I wasn't able to replicate this. I got a hash mismatch for the patch:

```
error: hash mismatch in fixed-output derivation '/nix/store/apw5dp8dg7p4xq9r8lx30jpan7c07ydm-boringssl-44b3df6f03d85c901767250329c571db405122d5.patch.drv':
         specified: sha256-lM+2lLvfDHnxLl+OgZ6R8Y4Z6JfA9AiDqboT1mbxmao=
            got:    sha256-GPQ4YGj5PIi8YSSFJ1ReqyNdcQidCYebJMIqELarcFA=
```

After correcting the hash I got a build failure.

```
python3.12-primp> error[E0425]: cannot find value `TLSEXT_TYPE_application_settings_new` in crate `ffi`
python3.12-primp>    --> /build/primp-0.12.0-vendor/boring2-4.15.0/src/ssl/mod.rs:572:19
python3.12-primp>     |
python3.12-primp> 572 |         Self(ffi::TLSEXT_TYPE_application_settings_new as u16);
python3.12-primp>     |                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ help: a constant with a similar name exists: `TLSEXT_TYPE_application_settings`
python3.12-primp>     |
python3.12-primp>    ::: /build/source/target/x86_64-unknown-linux-gnu/release/build/boring-sys2-e56c8ac74d327e1d/out/bindings.rs:3:210396
python3.12-primp>     |
python3.12-primp> 3   | ... 34 ; pub const TLSEXT_TYPE_application_settings : i32 = 17513 ; pub const TLSEXT_TYPE_encrypted_client_hello : i32 = 65037 ; pub cons...
python3.12-primp>     |          ------------------------------------------------ similarly named constant `TLSEXT_TYPE_application_settings` defined here
python3.12-primp> error: could not evaluate constant pattern
python3.12-primp>    --> /build/primp-0.12.0-vendor/boring2-4.15.0/src/ssl/mod.rs:636:13
python3.12-primp>     |
python3.12-primp> 636 |             ExtensionType::APPLICATION_SETTINGS_NEW => Some(24),
python3.12-primp>     |             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3.12-primp> For more information about this error, try `rustc --explain E0425`.
python3.12-primp> error: could not compile `boring2` (lib) due to 2 previous errors
python3.12-primp> 💥 maturin failed
```

Perhaps the patch URL is incorrect?
