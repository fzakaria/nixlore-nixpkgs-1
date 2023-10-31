From: "merspieler" <merspieler@airmail.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qutebrowser: Add pyperclip dependency
Date: Tue, 31 Oct 2023 22:26:31 +0000
Message-ID: <264682.patch.a4045204ffa8@nixpkgs.nixlore.dev>
In-Reply-To: <264682@nixpkgs.nixlore.dev>
References: <264682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264682/commits/a4045204ffa8c0b72b233be829cf5cd34c4f1ddf
X-GitHub-Login: merspieler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows the qute-bitwarden user script to copy the TOTP token to the clipboard
---
 pkgs/applications/networking/browsers/qutebrowser/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
index 054726f65948..03b03724aeef 100644
--- a/pkgs/applications/networking/browsers/qutebrowser/default.nix
+++ b/pkgs/applications/networking/browsers/qutebrowser/default.nix
@@ -57,6 +57,8 @@ python3.pkgs.buildPythonApplication {
     pynacl
     # extensive ad blocking
     adblock
+    # for the qute-bitwarden user script to be able to copy the TOTP token to clipboard
+    pyperclip
   ] ++ lib.optional stdenv.isLinux qtwayland
   );
 
