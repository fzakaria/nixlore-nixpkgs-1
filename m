From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Sun, 14 Jan 2024 06:42:22 +0000
Message-ID: <276050.c1890864145@nixpkgs.nixlore.dev>
In-Reply-To: <276050@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#issuecomment-1890864145
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have fixed the macOS compilation issues in #280875, but some artifact hashes appear to be wrong. I am not entirely sure that the use of the version patch is enough to correctly set the artifact platform; it was never meant for that to begin with.

```
┏━ 2 Errors: 
┃ error: hash mismatch in fixed-output derivation '/nix/store/nlmys1hksch6y3mhcbd9wlmpigh216w0-flutter-artifacts-android-x86_64-darwin.drv':
┃          specified: sha256-j8jstEE1RsTVHJbq6f6We0An+CyJz9JH/YClyNA4mwg=
┃             got:    sha256-0FBI0CGMcxyttkzrdyjJlkGAjFd/yMuAQS3pDrNXZZw=
┃ error: hash mismatch in fixed-output derivation '/nix/store/9zmspxfx323k13y127wmj9rszsd9rmpn-flutter-artifacts-universal-x86_64-darwin.drv':
┃          specified: sha256-quSFKx7TZRJpK+4YDt5f9jwr7rZsSsaXMxhJ8vIcczQ=
┃             got:    sha256-Qwf12gMqrW5nDC9Is08oxWTbKMptRQRAIb58JETq3xA=
┣━ Dependency Graph:
┃    ┌─ ✔ flutter-artifacts-macos-x86_64-darwin ⏱ 38s
┃    ├─ ✔ flutter-artifacts-ios-x86_64-darwin ⏱ 56s
┃    │  ┌─ ⚠ flutter-artifacts-android-x86_64-darwin failed with hash mismatch after ⏱ 1m35s
┃    ├─ ⏸ flutter-artifacts-android-x86_64-darwin
┃    │  ┌─ ⚠ flutter-artifacts-universal-x86_64-darwin failed with hash mismatch after ⏱ 58s
┃    ├─ ⏸ flutter-artifacts-universal-x86_64-darwin
┃    │  ┌─ ✔ flutter-artifacts-web-x86_64-darwin ⏱ 33s
┃    ├─ ✔ flutter-artifacts-web-x86_64-darwin ⏱ 27s
┃ ┌─ ⏸ flutter-cache-dir
┃ ⏸ flutter-wrapped-3.16.7-sdk-links
┣━━━ Builds         
┗━ ∑ ⏵ 0 │ ✔ 4 │ ⏸ 4 │ ⚠ Exited after 2 build failures at 22:41:35 after 1m49s
```

```
--- /nix/store/ik96y9b15zcaj13acq1xgszrxx7jwp1j-flutter-artifacts-universal-x86_64-darwin
+++ /nix/store/i6zj3ll0jd5m2yzvqpyz0ihc3ddalsay-flutter-artifacts-universal-x86_64-darwin
│   --- /nix/store/ik96y9b15zcaj13acq1xgszrxx7jwp1j-flutter-artifacts-universal-x86_64-darwin/artifacts
├── +++ /nix/store/i6zj3ll0jd5m2yzvqpyz0ihc3ddalsay-flutter-artifacts-universal-x86_64-darwin/artifacts
│ │   --- /nix/store/ik96y9b15zcaj13acq1xgszrxx7jwp1j-flutter-artifacts-universal-x86_64-darwin/artifacts/engine
│ ├── +++ /nix/store/i6zj3ll0jd5m2yzvqpyz0ihc3ddalsay-flutter-artifacts-universal-x86_64-darwin/artifacts/engine
│ │ ├── file list
│ │ │ @@ -1,2 +1,2 @@
│ │ │  common
│ │ │ -linux-x64
│ │ │ +darwin-x64
```
