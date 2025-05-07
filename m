From: "Will Cohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] csound: mark broken on darwin
Date: Wed, 07 May 2025 15:13:37 +0000
Message-ID: <404947.patch.b31ba33869a5@nixpkgs.nixlore.dev>
In-Reply-To: <404947@nixpkgs.nixlore.dev>
References: <404947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404947/commits/b31ba33869a56feb8c5b497fe1e99ba3842af0a1
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/csound/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/csound/default.nix b/pkgs/applications/audio/csound/default.nix
index f4ae7383d4e6..dc8989ef357c 100644
--- a/pkgs/applications/audio/csound/default.nix
+++ b/pkgs/applications/audio/csound/default.nix
@@ -85,5 +85,6 @@ stdenv.mkDerivation {
     license = licenses.lgpl21Plus;
     maintainers = [ maintainers.marcweber ];
     platforms = platforms.unix;
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
