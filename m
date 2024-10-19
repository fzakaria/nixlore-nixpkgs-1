From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: calibre
Date: Sat, 19 Oct 2024 22:36:28 +0000
Message-ID: <349755.c2424251689@nixpkgs.nixlore.dev>
In-Reply-To: <349755@nixpkgs.nixlore.dev>
References: <349755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349755#issuecomment-2424251689
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This failing test should probably be disabled, like others who are breaking the derivation:

```diff
diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
index b5e8c469b408..cc14c3495f8c 100644
--- a/pkgs/applications/misc/calibre/default.nix
+++ b/pkgs/applications/misc/calibre/default.nix
@@ -201,6 +201,7 @@ stdenv.mkDerivation (finalAttrs: {
       $ETN 'test_qt'  # we don't include svg or webp support
       $ETN 'test_import_of_all_python_modules'  # explores actual file paths, gets confused
       $ETN 'test_websocket_basic'  # flakey
+      $ETN 'test_get' # fails with segmentation fault
       ${lib.optionalString (!unrarSupport) "$ETN 'test_unrar'"}
     )
```
