From: "Tim Schumacher" <timschumi@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] udp-over-tcp: init at 0.4.0
Date: Sat, 21 Jun 2025 19:43:12 +0000
Message-ID: <418826.patch.20557ba94ba5@nixpkgs.nixlore.dev>
In-Reply-To: <418826@nixpkgs.nixlore.dev>
References: <418826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418826/commits/20557ba94ba5dfcd178e4f8e7f8c56a031b08f5a
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ud/udp-over-tcp/package.nix | 34 ++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ud/udp-over-tcp/package.nix

diff --git a/pkgs/by-name/ud/udp-over-tcp/package.nix b/pkgs/by-name/ud/udp-over-tcp/package.nix
new file mode 100644
index 000000000000..ce713befb818
--- /dev/null
+++ b/pkgs/by-name/ud/udp-over-tcp/package.nix
@@ -0,0 +1,34 @@
+{
+  fetchFromGitHub,
+  lib,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "udp-over-tcp";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "mullvad";
+    repo = "udp-over-tcp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nlLo5/CpieBuRpQyd0eybfkltZyt4qeiupkbtfL/qWE=";
+  };
+
+  cargoHash = "sha256-s72C+7q56dSwrmkUBy871rF1MvPkhg8780S+dN/ETh0=";
+  cargoBuildFlags = [
+    "--bins"
+    "--features"
+    "clap"
+  ];
+
+  meta = {
+    homepage = "https://github.com/mullvad/udp-over-tcp";
+    description = "Proxy UDP traffic over a TCP stream";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ timschumi ];
+    # No single mainProgram is listed here because tcp2udp and udp2tcp are equally important.
+  };
+})
