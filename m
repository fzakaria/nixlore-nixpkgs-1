From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] akkoma: make it even more nox
Date: Tue, 17 Dec 2024 21:49:29 +0000
Message-ID: <366012.patch.6329a3a86e43@nixpkgs.nixlore.dev>
In-Reply-To: <366012@nixpkgs.nixlore.dev>
References: <366012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366012/commits/6329a3a86e43b56ba6cdbe0abcd380df7cd128cc
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

beamPackages still leaks a headful Erlang :(
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d203cce4a970..5c5f62cffc56 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -910,7 +910,7 @@ with pkgs;
 
   akkoma = callPackage ../servers/akkoma {
     elixir = beam_nox.interpreters.elixir_1_16;
-    beamPackages = beamPackages.extend (self: super: { elixir = beam_nox.interpreters.elixir_1_16; });
+    beamPackages = beam_nox.packages.erlang.extend (self: super: { elixir = beam_nox.interpreters.elixir_1_16; });
   };
   akkoma-frontends = recurseIntoAttrs {
     akkoma-fe = callPackage ../servers/akkoma/akkoma-fe { };
