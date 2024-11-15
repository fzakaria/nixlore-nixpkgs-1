From: "Sense T" <2174238+senseab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] package addition crproxy
Date: Fri, 15 Nov 2024 08:27:55 +0000
Message-ID: <356098.patch.b75fcad58fc4@nixpkgs.nixlore.dev>
In-Reply-To: <356098@nixpkgs.nixlore.dev>
References: <356098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356098/commits/b75fcad58fc44d325537fe50921aa261875be533
X-GitHub-Login: senseab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crproxy/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/cr/crproxy/package.nix

diff --git a/pkgs/by-name/cr/crproxy/package.nix b/pkgs/by-name/cr/crproxy/package.nix
new file mode 100644
index 000000000000..42a5d7ad5b95
--- /dev/null
+++ b/pkgs/by-name/cr/crproxy/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "crproxy";
+  version = "0.12.4"; # stable
+
+  src = fetchFromGitHub {
+    owner = "DaoCloud";
+    repo = "crproxy";
+    rev = "v${version}";
+    hash = "sha256-jWSp0NzeXQu38fAaZ8eTqVN+uvpn6v5xgoi3N5SCQoc=";
+  };
+
+  vendorHash = "sha256-R78GbtTWgizvMz3HE83ZYxAbZBvCTbsuKLvPBCB5sx4=";
+
+  env.CGO_ENABLED = 0;
+
+  doCheck = true;
+
+  meta = {
+    description = "Generic Docker image proxy";
+    homepage = "https://github.com/DaoCloud/crproxy";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SenseT ];
+  };
+}
