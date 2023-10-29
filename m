From: "Julian Stecklina" <js@alien8.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] opentelemetry-collector: use systemd instead of systemdMinimal
Date: Sun, 29 Oct 2023 12:15:31 +0000
Message-ID: <264163.patch.7727dc58707e@nixpkgs.nixlore.dev>
In-Reply-To: <264163@nixpkgs.nixlore.dev>
References: <264163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264163/commits/7727dc58707e51c1a3f0397bbcc30f18819c245d
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/opentelemetry-collector/contrib.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/opentelemetry-collector/contrib.nix b/pkgs/tools/misc/opentelemetry-collector/contrib.nix
index e928544d240a..07d3f55cc5d3 100644
--- a/pkgs/tools/misc/opentelemetry-collector/contrib.nix
+++ b/pkgs/tools/misc/opentelemetry-collector/contrib.nix
@@ -2,7 +2,7 @@
 , fetchFromGitHub
 , lib
 , stdenv
-, systemdMinimal
+, systemd
 , withSystemd ? false
 }:
 
@@ -30,14 +30,14 @@ buildGoModule rec {
   CGO_ENABLED = 0;
 
   # journalctl is required in-$PATH for the journald receiver tests.
-  nativeCheckInputs = lib.optionals stdenv.isLinux [ systemdMinimal ];
+  nativeCheckInputs = lib.optionals stdenv.isLinux [ systemd ];
 
   # We don't inject the package into propagatedBuildInputs unless
   # asked to avoid hard-requiring a large package. For the journald
   # receiver to work, journalctl will need to be available in-$PATH,
   # so expose this as an option for those who want more control over
   # it instead of trusting the global $PATH.
-  propagatedBuildInputs = lib.optionals withSystemd [ systemdMinimal ];
+  propagatedBuildInputs = lib.optionals withSystemd [ systemd ];
 
   preCheck = "export CGO_ENABLED=1";
 
