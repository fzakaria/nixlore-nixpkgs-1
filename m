From: "dansbandit" <4530687+dansbandit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rvz: init at 1.0.3
Date: Fri, 24 Nov 2023 02:04:07 +0000
Message-ID: <269541.patch.9fa68648ea60@nixpkgs.nixlore.dev>
In-Reply-To: <269541@nixpkgs.nixlore.dev>
References: <269541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269541/commits/9fa68648ea6044fa1303b05032ca4e47266e6497
X-GitHub-Login: dansbandit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rv/rvz/package.nix | 47 +++++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/rv/rvz/package.nix

diff --git a/pkgs/by-name/rv/rvz/package.nix b/pkgs/by-name/rv/rvz/package.nix
new file mode 100644
index 000000000000..dc66ff233df4
--- /dev/null
+++ b/pkgs/by-name/rv/rvz/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  zlib,
+}:
+
+buildGoModule rec {
+  pname = "rvz";
+  version = "1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "bodgit";
+    repo = "rvz";
+    rev = "v${version}";
+    hash = "sha256-OxU+Pm9OfFuwmmc2+b7eLhN8JR3SB8cjvh9lPS0qJ5Y=";
+  };
+
+  vendorHash = "sha256-Spmp0ZuvC0IpbfZrXNzJQ18LIuRRfwvuwf3E7S+30GY=";
+
+  buildInputs = [ zlib ];
+
+  rev = "aa4ae9eeff06cd2942db0d5af5f4fa5872530256";
+  buildDate = "2022-11-18T23:11:47Z";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+    "-X main.commit=${rev}"
+    "-X main.date=${buildDate}"
+  ];
+
+  subPackages = [ "cmd/rvz" ];
+
+  checkPhase = ''
+    go test -v -short -coverprofile=cover.out ./...
+  '';
+
+  meta = {
+    description = "Golang library for reading RVZ disc images";
+    homepage = "https://github.com/bodgit/rvz";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ dansbandit ];
+    mainProgram = "rvz";
+  };
+}
