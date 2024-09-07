From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crates-io-cli: init at 4.0.2
Date: Sat, 07 Sep 2024 09:08:44 +0000
Message-ID: <327613.c2335126959@nixpkgs.nixlore.dev>
In-Reply-To: <327613@nixpkgs.nixlore.dev>
References: <327613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327613#issuecomment-2335126959
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 327613` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- crates-io-cli

@Aleksanaa, unfortunately the build failed for me due to:
```
error: builder for '/nix/store/w4idp76mqfyczclbniyg54idb0qjamqg-crates-io-cli-4.0.2.drv' failed with exit code 101;
       last 25 log lines:
       >   --> /private/tmp/nix-build-crates-io-cli-4.0.2.drv-0/crates-io-cli-4.0.2-vendor.tar.gz/time/src/format_description/parse/mod.rs:83:9
       >    |
       > 83 |     let items = format_items
       >    |         ^^^^^
       > ...
       > 86 |     Ok(items.into())
       >    |              ---- type must be known at this point
       >    |
       > help: consider giving `items` an explicit type, where the placeholders `_` are specified
       >    |
       > 83 |     let items: Box<_> = format_items
       >    |              ++++++++
       >
       >    Compiling event-listener v2.5.3
       >    Compiling home v0.5.5
       >    Compiling cc v1.0.83
       >    Compiling concurrent-queue v2.3.0
       >    Compiling waker-fn v1.1.1
       >    Compiling parking v2.2.0
       >    Compiling vcpkg v0.2.15
       >    Compiling numtoa v0.1.0
       > For more information about this error, try `rustc --explain E0282`.
       >    Compiling tempfile v3.8.0
       > error: could not compile `time` (lib) due to 1 previous error
       > warning: build failed, waiting for other jobs to finish...
```
See [`build.log`](https://github.com/user-attachments/files/16917239/build.log) for further details.
