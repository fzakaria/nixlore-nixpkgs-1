From: "paumr" <paum@bdisk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/archi: fail if error on welcome page
Date: Fri, 17 Nov 2023 21:53:44 +0000
Message-ID: <268182.patch.09d1f6a15aa6@nixpkgs.nixlore.dev>
In-Reply-To: <268182@nixpkgs.nixlore.dev>
References: <268182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268182/commits/09d1f6a15aa66f75e80a62d9205124e23b49df2e
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During PR #264480 it was noticed that Archi shipped broken code.
To prevent the merging of such changes, and to notice such errors in the
future the tests should fail if the welcome page shows an error.
---
 nixos/tests/archi.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/tests/archi.nix b/nixos/tests/archi.nix
index 59f2e940c005..aac4c0ded669 100644
--- a/nixos/tests/archi.nix
+++ b/nixos/tests/archi.nix
@@ -27,5 +27,14 @@ import ./make-test-python.nix ({ lib, ... }: {
          machine.wait_for_text("Welcome to Archi")
 
          machine.screenshot("welcome-screen")
+
+         for s in machine.get_screen_text_variants():
+           if "error" in s.lower():
+             print("############################################")
+             print("# Error detected:")
+             print("############################################")
+             print(s)
+             print("############################################")
+             exit(1)
   '';
 })
