From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] open-policy-agent: enable __darwinAllowLocalNetworking
Date: Mon, 31 Mar 2025 13:35:29 +0000
Message-ID: <394921.patch.dadb23409476@nixpkgs.nixlore.dev>
In-Reply-To: <394921@nixpkgs.nixlore.dev>
References: <394921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394921/commits/dadb234094761065149f148dab69ee82357978e6
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To fix test that requires networking in the darwin sandbox.
---
 pkgs/by-name/op/open-policy-agent/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/open-policy-agent/package.nix b/pkgs/by-name/op/open-policy-agent/package.nix
index 2285ad4b44c2..bfc77844fe82 100644
--- a/pkgs/by-name/op/open-policy-agent/package.nix
+++ b/pkgs/by-name/op/open-policy-agent/package.nix
@@ -99,6 +99,9 @@ buildGoModule rec {
     runHook postInstallCheck
   '';
 
+  # Required for tests that need networking
+  __darwinAllowLocalNetworking = true;
+
   meta = with lib; {
     mainProgram = "opa";
     homepage = "https://www.openpolicyagent.org";
