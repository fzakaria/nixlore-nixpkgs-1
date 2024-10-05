From: "bmanuel" <bmanuel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata: add missing darwin dependencies
Date: Sat, 05 Oct 2024 19:34:05 +0000
Message-ID: <334243.c2395167841@nixpkgs.nixlore.dev>
In-Reply-To: <334243@nixpkgs.nixlore.dev>
References: <334243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334243#issuecomment-2395167841
X-GitHub-Login: bmanuel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the errors that I am seeing. The hashes match, so I'm really not sure why I am getting the errors at all. Happy to take this over to that PR or over to Matrix so we don't add unrelated comments to this PR.

```
error: builder for '/nix/store/89ivsbz832bq06zc4k6b7fcarmyhdmby-adv_cmds-231.drv' failed with exit code 1;
       last 10 log lines:
       > source root is source
       > error: hash mismatch in adv_cmds.xcodeproj/project.pbxproj
       >         specified: sha256-2p/JyMPw6acHphvzkaJXPXGwxCUEoxryCejww5kPHvQ=
       >            got:    sha256-2p/JyMPw6acHphvzkaJXPXGwxCUEoxryCejww5kPHvQ=
       >
       > Upstream Xcode project has changed. Update `meson.build` with any changes, then update `xcodeHash`.
       > 1. Set xcodeHash to an empty string: `xcodeHash = "";`
       > 2. Build the derivation and wait for it to fail with a hash mismatch
       > 3. Copy the "got: sha256-..." value back into the xcodeHash field
       >    You should have: xcodeHash = "sha256-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX=";
       For full logs, run 'nix-store -l /nix/store/89ivsbz832bq06zc4k6b7fcarmyhdmby-adv_cmds-231.drv'.
error: builder for '/nix/store/mv74f4dwy39cni51a9z287q8wyk98scb-copyfile-213.drv' failed with exit code 1;
       last 10 log lines:
       > source root is source
       > error: hash mismatch in copyfile.xcodeproj/project.pbxproj
       >         specified: sha256-SYW6pBlCQkcbkBqCq+W/mDYZZ7/co2HlPZwXzgh/LnI=
       >            got:    sha256-SYW6pBlCQkcbkBqCq+W/mDYZZ7/co2HlPZwXzgh/LnI=
       >
       > Upstream Xcode project has changed. Update `meson.build` with any changes, then update `xcodeHash`.
       > 1. Set xcodeHash to an empty string: `xcodeHash = "";`
       > 2. Build the derivation and wait for it to fail with a hash mismatch
       > 3. Copy the "got: sha256-..." value back into the xcodeHash field
       >    You should have: xcodeHash = "sha256-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX=";
       For full logs, run 'nix-store -l /nix/store/mv74f4dwy39cni51a9z287q8wyk98scb-copyfile-213.drv'.
error: builder for '/nix/store/zv489djkm0pgxrnn6alkmb832flfvrlw-libresolv-83.drv' failed with exit code 1;
       last 10 log lines:
       > source root is source
       > error: hash mismatch in libresolv.xcodeproj/project.pbxproj
       >         specified: sha256-yHNa6cpI3T4R/iakeHmL6S/c9p+VpYR4fudv2UXUpnY=
       >            got:    sha256-yHNa6cpI3T4R/iakeHmL6S/c9p+VpYR4fudv2UXUpnY=
       >
       > Upstream Xcode project has changed. Update `meson.build` with any changes, then update `xcodeHash`.
       > 1. Set xcodeHash to an empty string: `xcodeHash = "";`
       > 2. Build the derivation and wait for it to fail with a hash mismatch
       > 3. Copy the "got: sha256-..." value back into the xcodeHash field
       >    You should have: xcodeHash = "sha256-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX=";
       For full logs, run 'nix-store -l /nix/store/zv489djkm0pgxrnn6alkmb832flfvrlw-libresolv-83.drv'.
```
