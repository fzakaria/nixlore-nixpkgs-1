From: "jayrovacsek" <jay@rovacsek.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] authelia: fix session termination bug
Date: Sun, 23 Mar 2025 03:09:37 +0000
Message-ID: <392258.patch.1de35b7af080@nixpkgs.nixlore.dev>
In-Reply-To: <392258@nixpkgs.nixlore.dev>
References: <392258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392258/commits/1de35b7af080dab016595f528494c87e97eeeeb5
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/authelia/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/authelia/default.nix b/pkgs/servers/authelia/default.nix
index 364060ca90d2..beea275ace20 100644
--- a/pkgs/servers/authelia/default.nix
+++ b/pkgs/servers/authelia/default.nix
@@ -51,6 +51,11 @@ buildGoModule rec {
       "-X ${p}.BuildExtra=nixpkgs"
     ];
 
+  # It is required to set this to avoid a change in the
+  # handling of sync map in go 1.24+
+  # Upstream issue: https://github.com/authelia/authelia/issues/8980
+  env.GOEXPERIMENT = "nosynchashtriemap";
+
   # several tests with networking and several that want chromium
   doCheck = false;
 
