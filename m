From: "fleaz" <mail@felixbreidenstein.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/frigate: Also listen on port 5000
Date: Sat, 04 Jan 2025 17:41:44 +0000
Message-ID: <370921.patch.e72a66935ab8@nixpkgs.nixlore.dev>
In-Reply-To: <370921@nixpkgs.nixlore.dev>
References: <370921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370921/commits/e72a66935ab8d826c6d357bd4fd27925ab64645e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Frigate wants to connect on 127.0.0.1:5000 for unauthenticated requests
by checking the request port. This adress is hardcoded in the source.
See https://github.com/NixOS/nixpkgs/issues/370349 for more details

(cherry picked from commit 3c30d8182ee17525bf66e815b1fa56d58170a17d)
---
 nixos/modules/services/video/frigate.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index bc0f5d496afb..2bfe4d68aa2a 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -481,6 +481,10 @@ in
           };
         };
         extraConfig = ''
+          # Frigate wants to connect on 127.0.0.1:5000 for unauthenticated requests
+          # https://github.com/NixOS/nixpkgs/issues/370349
+          listen 127.0.0.1:5000;
+
           # vod settings
           vod_base_url "";
           vod_segments_base_url "";
