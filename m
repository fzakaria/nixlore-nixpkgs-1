From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] elixir: switch 1_16 to erlang 26
Date: Thu, 04 Jan 2024 16:59:15 +0000
Message-ID: <278734.patch.8340cade3510@nixpkgs.nixlore.dev>
In-Reply-To: <278734@nixpkgs.nixlore.dev>
References: <278734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278734/commits/8340cade3510aeeedba8c899a3f6c8c5473f80ba
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/beam-packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
index 06015d614e20..b6eee6ce9e64 100644
--- a/pkgs/top-level/beam-packages.nix
+++ b/pkgs/top-level/beam-packages.nix
@@ -85,7 +85,10 @@ in
     # access for example elixir built with different version of Erlang, use
     # `beam.packages.erlang_24.elixir`.
     inherit (self.packages.erlang)
-      elixir elixir_1_16 elixir_1_15 elixir_1_14 elixir_1_13 elixir_1_12 elixir_1_11 elixir_1_10 elixir-ls lfe lfe_2_1;
+      elixir_1_15 elixir_1_14 elixir_1_13 elixir_1_12 elixir_1_11 elixir_1_10 elixir-ls lfe lfe_2_1;
+    # setting default erlang to 26 breaks a lot of packages, so the switch
+    # is only made for elixir_16
+    inherit (self.packages.erlang_26) elixir elixir_1_16;
   } // interpretersAliases;
 
   # Helper function to generate package set with a specific Erlang version.
