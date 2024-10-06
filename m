From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CraftOS-PC plugins
Date: Sun, 06 Oct 2024 00:31:33 +0000
Message-ID: <346758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346758
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an issue for tracking progress towards building CraftOS-PC's plugins reproducibly in Nixpkgs.

## Tasks
- [ ] Install craftos2-lua at `craftos2-liblua.so` instead of just `liblua.so`
   - This path is used in the packages maintained by upstream ([ref](https://github.com/MCJack123/craftos2-release-resources/blob/524cdf0c47f3f59174f3f180a682f4701ed6a068/ubuntu/debian_craftos-pc/rules#L12))
   - Building the packages presumably fails when the library is not at the correct path
- [ ] Install Lua headers to `$dev/include` ([ref](https://github.com/MCJack123/craftos2-release-resources/blob/524cdf0c47f3f59174f3f180a682f4701ed6a068/ubuntu/debian_craftos-pc/rules#L30))
- [ ] Make a new attrset for CraftOS-PC plugins (probably `passthru.plugins`)
  - [ ] Document it
- [ ] Package the following plugins in their own derivations ([repository](https://github.com/MCJack123/craftos2-plugins)):
  - [ ] ccemux
  - [ ] computronics-tape
  - [ ] discord
  - [ ] glasses
  - [ ] joystick
  - [ ] periphemu_lua
  - [ ] sound
  - Other out-of-tree plugins, if they exist

## Maintainer ping
@tomodachi94 (me) and @siraben. I am planning on working on this when I have time.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346758
