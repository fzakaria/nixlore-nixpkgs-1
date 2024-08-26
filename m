From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Mon, 26 Aug 2024 18:42:09 +0000
Message-ID: <337109.c2310837449@nixpkgs.nixlore.dev>
In-Reply-To: <337109@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#issuecomment-2310837449
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I read the error message lol, I asked because I did what it suggested and it still showed an error, but it looks like it can't find the file to begin with.

Not sure what you mean, it works fine:
```
% nix run nixpkgs#gh -- pr checkout -f 337109
% nix-shell
$ nixfmt 'nixos/modules/services/torrent/qbittorrent-nox.nix'
$ git diff
diff --git a/nixos/modules/services/torrent/qbittorrent-nox.nix b/nixos/modules/services/torrent/qbittorrent-nox.nix
index 55bd6805d4b7..cf2cfe5bdbbd 100644
--- a/nixos/modules/services/torrent/qbittorrent-nox.nix
+++ b/nixos/modules/services/torrent/qbittorrent-nox.nix
@@ -1,6 +1,13 @@
-{ config, lib, pkgs, ... }:
-let cfg = config.services.qbittorrent-nox;
-in {
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.qbittorrent-nox;
+in
+{
   # meta.doc = "./qbittorrent-nox.md"; # TODO remind me, since I rather write it later, than write now and rewrite later.

   options.services.qbittorrent-nox = {
@@ -9,15 +16,13 @@ in {
     dataDir = lib.mkOption {
       type = lib.types.path;
:...skipping...
```
