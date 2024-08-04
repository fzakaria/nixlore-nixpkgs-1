From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termsvg: init at 0.9.2
Date: Sun, 04 Aug 2024 01:25:20 +0000
Message-ID: <332131.patch.eb146164560b@nixpkgs.nixlore.dev>
In-Reply-To: <332131@nixpkgs.nixlore.dev>
References: <332131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332131/commits/eb146164560bbd947bc4417b4f3e8304895d0be9
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termsvg/package.nix | 35 +++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/te/termsvg/package.nix

diff --git a/pkgs/by-name/te/termsvg/package.nix b/pkgs/by-name/te/termsvg/package.nix
new file mode 100644
index 000000000000..9726eeb44474
--- /dev/null
+++ b/pkgs/by-name/te/termsvg/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "termsvg";
+  version = "0.9.2";
+
+  src = fetchFromGitHub {
+    owner = "mrmarble";
+    repo = "termsvg";
+    rev = "v${version}";
+    hash = "sha256-q6xjsoxQTIQwPYkBTGwLfTt1VQ8GJPdsiP5dvTyEBIw=";
+  };
+
+  vendorHash = "sha256-HhJcf+NwM1h0Hh76LU/cddaLoCaQdyuKLSvDFmiKEEg=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${version}"
+    "-X=main.commit=${src.rev}"
+    "-X=main.date=1970-01-01T00:00:00Z"
+  ];
+
+  meta = with lib; {
+    description = "Record, share and export your terminal as a animated SVG image";
+    homepage = "https://github.com/mrmarble/termsvg";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ pbsds ];
+    mainProgram = "termsvg";
+  };
+}
