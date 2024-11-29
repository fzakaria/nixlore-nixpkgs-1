From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] parca-debuginfo: init at 0.11.0
Date: Fri, 29 Nov 2024 14:21:46 +0000
Message-ID: <360132.patch.c0f61fe3d4a7@nixpkgs.nixlore.dev>
In-Reply-To: <360132@nixpkgs.nixlore.dev>
References: <360132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360132/commits/c0f61fe3d4a780f79399fedf00624bdc3bb9c19a
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parca-debuginfo/package.nix | 34 +++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/pa/parca-debuginfo/package.nix

diff --git a/pkgs/by-name/pa/parca-debuginfo/package.nix b/pkgs/by-name/pa/parca-debuginfo/package.nix
new file mode 100644
index 000000000000..39acbf3d2633
--- /dev/null
+++ b/pkgs/by-name/pa/parca-debuginfo/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "parca-debuginfo";
+  version = "0.11.0";
+
+  src = fetchFromGitHub {
+    owner = "parca-dev";
+    repo = "parca-debuginfo";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-gL1BgDtEf2Q7yxzpoiTJY+nsRlsWv3zYzLVvaVijMDM=";
+  };
+
+  vendorHash = "sha256-xtKkKhKQmZcCIFTOH+oM5a2cPlAWlJPRNQWfrAl2948=";
+
+  ldflags = [
+    "-X=main.version=${version}"
+    "-X=main.commit=${src.rev}"
+  ];
+
+  meta = {
+    description = "Command line utility for handling debuginfos";
+    changelog = "https://github.com/parca-dev/parca-debuginfo/releases/tag/v${version}";
+    homepage = "https://github.com/parca-dev/parca-debuginfo";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jnsgruk ];
+    platforms = lib.platforms.unix;
+    mainProgram = "parca-debuginfo";
+  };
+}
