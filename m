From: "Joseph Lozano" <me@lozanojoseph.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix 'error: attribute 'erlang_27_javac' missing'
Date: Mon, 03 Jun 2024 03:35:47 +0000
Message-ID: <316795.patch.4fa5d74a792c@nixpkgs.nixlore.dev>
In-Reply-To: <316795@nixpkgs.nixlore.dev>
References: <316795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316795/commits/4fa5d74a792cfdacf23dfc1b1dede22ecb94192c
X-GitHub-Login: joseph-lozano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/beam-packages.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
index eeae068f5424..d634ec8b8ac4 100644
--- a/pkgs/top-level/beam-packages.nix
+++ b/pkgs/top-level/beam-packages.nix
@@ -37,6 +37,12 @@ in
       exdoc = self.packages.erlang_26.ex_doc;
       inherit wxSupport systemdSupport;
     };
+    erlang_27_odbc = self.interpreters.erlang_27.override { odbcSupport = true; };
+    erlang_27_javac = self.interpreters.erlang_27.override { javacSupport = true; };
+    erlang_27_odbc_javac = self.interpreters.erlang_27.override {
+      javacSupport = true;
+      odbcSupport = true;
+    };
 
     erlang_26 = self.beamLib.callErlang ../development/interpreters/erlang/26.nix {
       wxGTK = wxGTK32;
