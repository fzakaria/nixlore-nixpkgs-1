From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grpcwebproxy: init at 0.15.0
Date: Thu, 15 Feb 2024 15:08:55 +0000
Message-ID: <289071.patch.5fed8dc1e8a4@nixpkgs.nixlore.dev>
In-Reply-To: <289071@nixpkgs.nixlore.dev>
References: <289071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289071/commits/5fed8dc1e8a414b9c34e36ddb391f1323e9fe9ec
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grpcwebproxy/package.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/by-name/gr/grpcwebproxy/package.nix

diff --git a/pkgs/by-name/gr/grpcwebproxy/package.nix b/pkgs/by-name/gr/grpcwebproxy/package.nix
new file mode 100644
index 000000000000..98bf44047688
--- /dev/null
+++ b/pkgs/by-name/gr/grpcwebproxy/package.nix
@@ -0,0 +1,24 @@
+{ buildGoModule, fetchFromGitHub, lib }:
+buildGoModule rec {
+  pname = "grpcwebproxy";
+  version = "0.15.0";
+
+  src = fetchFromGitHub {
+    owner = "improbable-eng";
+    repo = "grpc-web";
+    rev = "v${version}";
+    sha256 = "sha256-oWquyiEUV9dsdT7GrfCztw/Dp5FOTS7nQSSQ8xGw4tk=";
+  };
+
+  subPackages = [ "go/grpcwebproxy" ];
+  vendorHash = "sha256-8KRjugc+Bde0HqjzpY0Ib/JbsoIwEwJTKmk/EvHnaME=";
+
+  meta = with lib; {
+    description = "A small reverse proxy that can front existing gRPC servers and expose their functionality using gRPC-Web protocol";
+    homepage = "https://github.com/improbable-eng/grpc-web";
+    license = licenses.asl20;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ bouk ];
+    mainProgram = "grpcwebproxy";
+  };
+}
