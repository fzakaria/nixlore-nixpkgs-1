From: "Lach" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] octoprint.plugins.bgcode: init at 0.2.0
Date: Mon, 17 Mar 2025 07:33:40 +0000
Message-ID: <390591.patch.b2ccd60da6d6@nixpkgs.nixlore.dev>
In-Reply-To: <390591@nixpkgs.nixlore.dev>
References: <390591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390591/commits/b2ccd60da6d6f900bb8711f5991549249d7934c8
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lach <iam@lach.pw>
---
 pkgs/by-name/oc/octoprint/plugins.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index 8eb54daceef5..cce0dc9937a1 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -665,6 +665,26 @@ in
       maintainers = with maintainers; [ j0hax ];
     };
   };
+
+  bgcode = buildPlugin rec {
+    pname = "OctoPrint-BGCode";
+    version = "0.2.0";
+    src = fetchFromGitHub {
+      owner = "jneilliii";
+      repo = pname;
+      rev = "refs/tags/${version}";
+      hash = "sha256-LHK1LfYXAQV2GvWfG6AFf9haU9zcCP/fZB2UwKbm1i4=";
+    };
+
+    propagatedBuildInputs = with super; [ pybgcode ];
+
+    meta = with lib; {
+      description = "Binary Gcode support for Octoprint";
+      homepage = "https://github.com/jneilliii/OctoPrint-BGCode";
+      license = licenses.agpl3Plus;
+      maintainers = with maintainers; [ lach ];
+    };
+  };
 } // lib.optionalAttrs config.allowAliases {
   octoprint-dashboard = super.dashboard;
 }
