From: "Ollie Relph" <ollie@relph.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Add adr-tools
Date: Fri, 09 Feb 2024 12:40:29 +0000
Message-ID: <287479.patch.881e48547fd1@nixpkgs.nixlore.dev>
In-Reply-To: <287479@nixpkgs.nixlore.dev>
References: <287479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287479/commits/881e48547fd10b9334115dca22c51ddb28178951
X-GitHub-Login: BBB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2405.section.md   |  2 ++
 pkgs/by-name/ad/adr-tools/package.nix         | 26 +++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/ad/adr-tools/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index d3efc1789cdc..bb7c7e360aa0 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -73,6 +73,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
 
 - [ALVR](https://github.com/alvr-org/alvr), a VR desktop streamer. Available as [programs.alvr](#opt-programs.alvr.enable)
 
+- [ADR Tools](https://github.com/npryce/adr-tools), tools for managing ADRs.
+
 - [RustDesk](https://rustdesk.com), a full-featured open source remote control alternative for self-hosting and security with minimal configuration. Alternative to TeamViewer.
 
 - [systemd-lock-handler](https://git.sr.ht/~whynothugo/systemd-lock-handler/), a bridge between logind D-Bus events and systemd targets. Available as [services.systemd-lock-handler.enable](#opt-services.systemd-lock-handler.enable).
diff --git a/pkgs/by-name/ad/adr-tools/package.nix b/pkgs/by-name/ad/adr-tools/package.nix
new file mode 100644
index 000000000000..72a84210ca58
--- /dev/null
+++ b/pkgs/by-name/ad/adr-tools/package.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv, fetchurl, testers, adr-tools }:
+
+stdenv.mkDerivation rec {
+  pname = "adr-tools";
+  version = "3.0.0";
+
+  src = fetchurl {
+    url = "https://github.com/npryce/${pname}/archive/refs/tags/${version}.tar.gz";
+    hash = "sha256-lJDzGkV8JTxBEzE+1jUu/L+PkklwowmghIiDO5wyXXw=";
+  };
+
+  sourceRoot = "${pname}-${version}/src";
+
+  postInstall = ''
+    mkdir -p $out/
+    cp -r ./* $out/
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/npryce/${pname}";
+    description = "CLI tool for working with Architecture Decision Records";
+    license = licenses.cc-by-40;
+    maintainers = [ maintainers.bbb ];
+    mainProgram = "adr";
+  };
+}
