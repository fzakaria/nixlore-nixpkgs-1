From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] artalk: init at 2.8.6
Date: Thu, 02 May 2024 03:18:06 +0000
Message-ID: <308423.patch.401600913705@nixpkgs.nixlore.dev>
In-Reply-To: <308423@nixpkgs.nixlore.dev>
References: <308423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308423/commits/4016009137056faa15bbc0c5604d750056a7d40a
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/artalk/package.nix | 50 ++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/ar/artalk/package.nix

diff --git a/pkgs/by-name/ar/artalk/package.nix b/pkgs/by-name/ar/artalk/package.nix
new file mode 100644
index 000000000000..d2f71dac740f
--- /dev/null
+++ b/pkgs/by-name/ar/artalk/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  artalk,
+  testers,
+  fetchurl,
+}:
+buildGoModule rec {
+  pname = "artalk";
+  version = "2.8.6";
+
+  src = fetchFromGitHub {
+    owner = "ArtalkJS";
+    repo = "artalk";
+    rev = "v${version}";
+    hash = "sha256-ya/by1PaWdYS/Fsbu6wDKuUcPy55/2F5hJEqko4K57o=";
+  };
+  web = fetchurl {
+    url = "https://github.com/${src.owner}/${src.repo}/releases/download/v${version}/artalk_ui.tar.gz";
+    hash = "sha256-3Rg5mCFigLkZ+X8Fxe6A16THd9j6hcTYMEAKU1SrLMw=";
+  };
+
+  CGO_ENABLED = 1;
+
+  vendorHash = "sha256-R4/keVGCpCZfLrb2OrK9vdK+N+VKFLAvFXEOA1feqKo=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/ArtalkJS/Artalk/internal/config.Version=${version}"
+    "-X github.com/ArtalkJS/Artalk/internal/config.CommitHash=${version}"
+  ];
+  preBuild = ''
+    tar -xzf ${web}
+    cp -r ./artalk_ui/* ./public
+  '';
+
+  passthru.tests = {
+    version = testers.testVersion { package = artalk; };
+  };
+
+  meta = with lib; {
+    description = "A self-hosted comment system";
+    homepage = "https://github.com/ArtalkJS/Artalk";
+    license = licenses.mit;
+    maintainers = with maintainers; [ moraxyc ];
+    mainProgram = "Artalk";
+  };
+}
