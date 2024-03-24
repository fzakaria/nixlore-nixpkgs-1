From: "raph-rc" <raph-rc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] espanso: from 2.1.8 -> 2.2.1
Date: Sun, 24 Mar 2024 04:10:33 +0000
Message-ID: <298530.c2016686932@nixpkgs.nixlore.dev>
In-Reply-To: <298530@nixpkgs.nixlore.dev>
References: <298530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298530#issuecomment-2016686932
X-GitHub-Login: raph-rc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey all, I am trying to bump the version of espanso so that it works on wayland. Version 2.2.1 seems to fix the issues outlined [here](https://www.reddit.com/r/NixOS/comments/1974sfo/espanso_wayland_anyone_doing_this/). However, it seems that the `cargo.lock` file is out of date and therefore I cannot run the tests using `nix-build --attr pkgs.espanso.passthru.tests`. I get the following error:
```
---
>  "xml-rs 0.8.3",
3511c3481
< version = "0.8.8"
---
> version = "0.8.3"
3513c3483
< checksum = "4f20f14e2bd1fef6ec891d50dbb37c7290a0568a6bbd9020bf62010d02b6f80e"
---
> checksum = "b07db065a5cf61a7e4ba64f29e67db906fb1787316516c4e6e5ff0fea1efcd8a"

ERROR: cargoHash or cargoSha256 is out of date

Cargo.lock is not the same in /build/cargo-vendor-dir

To fix the issue:
1. Set cargoHash/cargoSha256 to an empty string: `cargoHash = "";`
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the "got: sha256-..." value back into the cargoHash field
   You should have: cargoHash = "sha256-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX=";

error: builder for '/nix/store/yqwjx6wjxx7w6lixplj2swgrisxws9vv-espanso-2.2.1.drv' failed with exit code 1;
       last 10 log lines:
       > ERROR: cargoHash or cargoSha256 is out of date
       >
       > Cargo.lock is not the same in /build/cargo-vendor-dir
       >
       > To fix the issue:
       > 1. Set cargoHash/cargoSha256 to an empty string: `cargoHash = "";`
       > 2. Build the derivation and wait for it to fail with a hash mismatch
       > 3. Copy the "got: sha256-..." value back into the cargoHash field
       >    You should have: cargoHash = "sha256-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX=";
       >
       For full logs, run 'nix log /nix/store/yqwjx6wjxx7w6lixplj2swgrisxws9vv-espanso-2.2.1.drv'.
error: 1 dependencies of derivation '/nix/store/7rdff2ff4kvy0y1ni4bfdifswf9346py-espanso-2.2.1-test-version.drv' failed to build
```
I do not know how to update the `cargo.lock` file properly for a nix expression. I also could not find any resources on the internet or the manual. Some help in that regard/links to relevant documentation would be highly appreciated. Thanks!!
