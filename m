From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stunner: init at 0.0.8
Date: Wed, 05 Mar 2025 12:33:12 +0000
Message-ID: <387280.patch.f88706fa0fa7@nixpkgs.nixlore.dev>
In-Reply-To: <387280@nixpkgs.nixlore.dev>
References: <387280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387280/commits/f88706fa0fa7790a6d0d685889c8a860a5317c11
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stunner/package.nix | 43 +++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/st/stunner/package.nix

diff --git a/pkgs/by-name/st/stunner/package.nix b/pkgs/by-name/st/stunner/package.nix
new file mode 100644
index 000000000000..4ca82acfd99b
--- /dev/null
+++ b/pkgs/by-name/st/stunner/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+let
+  version = "0.0.8";
+in
+buildGoModule {
+  pname = "stunner";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "jaxxstorm";
+    repo = "stunner";
+    tag = "v${version}";
+    hash = "sha256-jZNM58aP2hBfuAIFjSCwdBkCbDA5KDTlZV8AkoWnhD4=";
+  };
+
+  vendorHash = "sha256-arWRaTqaN6Ji6MjTZdp8J7bs6NjbdY7YkueKMBdAAts=";
+
+  ldflags = [
+    "-X=main.Version=${version}"
+  ];
+
+  meta = {
+    description = "Detect your NAT quickly and easily, and that's the bottom line";
+    longDescription = ''
+      Stunner is a small Go CLI tool that sends STUN Binding Requests to
+      multiple Tailscale DERP servers (or any STUN servers you specify) and
+      reports the resulting NAT classification. This helps you determine
+      whether you're behind a Full Cone, Symmetric NAT, Restricted, or
+      otherwise, by analyzing how multiple STUN servers perceive your external
+      IP/port mapping.
+    '';
+    homepage = "https://github.com/jaxxstorm/stunner";
+    changelog = "https://github.com/jaxxstorm/stunner/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jk ];
+    mainProgram = "stunner";
+  };
+}
