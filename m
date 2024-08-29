From: "dxwil" <dxwil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox: add aarch64 widevine support
Date: Thu, 29 Aug 2024 18:37:20 +0000
Message-ID: <338245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338245
X-GitHub-Login: dxwil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We recently pushed an update to [widevine-cdm](https://github.com/NixOS/nixpkgs/blob/05d8b74b04f1b16898c4b81da8eef65ac432e4e3/pkgs/applications/networking/browsers/misc/widevine-cdm.nix#L13) that enables support for aarch64. For chromium, the `enableWideVine` flag downloads the widevine-cdm package and enables it, therefore the changes for aarch64 widevine will work for chromium out of the box. Firefox however has a different approach to enabling widevine, when a user enables drm from withing FF, it download widevine from Google directly, but only x64 binaries, because Google only publishes those directly. 

So what would the ideal system be to enable widevine on Firefox through the widevine-cdm package, that only thing in FF that needs to be done is MOZ_GMP_PATH needs to be set as well as a few preferences. Refer to this: https://gist.github.com/psanford/1f70a0838c308d28478cf27a9b55c43d?permalink_comment_id=5165332#gistcomment-5165332

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338245
