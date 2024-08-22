From: "Alexander Lash" <167740+abl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] bump go-m1cpu to 0.1.6 to fix build issues
Date: Thu, 22 Aug 2024 22:25:20 +0000
Message-ID: <336636.patch.0904dd54a6db@nixpkgs.nixlore.dev>
In-Reply-To: <336636@nixpkgs.nixlore.dev>
References: <336636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336636/commits/0904dd54a6db590796db3813aef79fb7bed7c31f
X-GitHub-Login: abl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../otel-desktop-viewer/go-m1cpu-0.1.6.patch  | 31 +++++++++++++++++++
 .../ot/otel-desktop-viewer/package.nix        |  3 +-
 2 files changed, 33 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ot/otel-desktop-viewer/go-m1cpu-0.1.6.patch

diff --git a/pkgs/by-name/ot/otel-desktop-viewer/go-m1cpu-0.1.6.patch b/pkgs/by-name/ot/otel-desktop-viewer/go-m1cpu-0.1.6.patch
new file mode 100644
index 000000000000..bd9a38c1bf13
--- /dev/null
+++ b/pkgs/by-name/ot/otel-desktop-viewer/go-m1cpu-0.1.6.patch
@@ -0,0 +1,31 @@
+diff --git a/go.mod b/go.mod
+index 7076391..2dbc728 100644
+--- a/go.mod
++++ b/go.mod
+@@ -17,7 +17,7 @@ require (
+ 
+ require (
+ 	github.com/fsnotify/fsnotify v1.6.0 // indirect
+-	github.com/shoenig/go-m1cpu v0.1.4 // indirect
++	github.com/shoenig/go-m1cpu v0.1.6 // indirect
+ 	go.opentelemetry.io/collector/consumer v0.77.0 // indirect
+ 	go.opentelemetry.io/collector/featuregate v0.77.0 // indirect
+ 	go.opentelemetry.io/collector/pdata v1.0.0-rcv0011 // indirect
+diff --git a/go.sum b/go.sum
+index e2f6dc9..6a5e0d2 100644
+--- a/go.sum
++++ b/go.sum
+@@ -389,10 +389,11 @@ github.com/ryanuber/go-glob v1.0.0/go.mod h1:807d1WSdnB0XRJzKNil9Om6lcp/3a0v4qIH
+ github.com/sean-/seed v0.0.0-20170313163322-e2103e2c3529/go.mod h1:DxrIzT+xaE7yg65j358z/aeFdxmN0P9QXhEzd20vsDc=
+ github.com/shirou/gopsutil/v3 v3.23.3 h1:Syt5vVZXUDXPEXpIBt5ziWsJ4LdSAAxF4l/xZeQgSEE=
+ github.com/shirou/gopsutil/v3 v3.23.3/go.mod h1:lSBNN6t3+D6W5e5nXTxc8KIMMVxAcS+6IJlffjRRlMU=
+-github.com/shoenig/go-m1cpu v0.1.4 h1:SZPIgRM2sEF9NJy50mRHu9PKGwxyyTTJIWvCtgVbozs=
+ github.com/shoenig/go-m1cpu v0.1.4/go.mod h1:Wwvst4LR89UxjeFtLRMrpgRiyY4xPsejnVZym39dbAQ=
+-github.com/shoenig/test v0.6.3 h1:GVXWJFk9PiOjN0KoJ7VrJGH6uLPnqxR7/fe3HUPfE0c=
++github.com/shoenig/go-m1cpu v0.1.6 h1:nxdKQNcEB6vzgA2E2bvzKIYRuNj7XNJ4S/aRSwKzFtM=
++github.com/shoenig/go-m1cpu v0.1.6/go.mod h1:1JJMcUBvfNwpq05QDQVAnx3gUHr9IYF7GNg9SUEw2VQ=
+ github.com/shoenig/test v0.6.3/go.mod h1:byHiCGXqrVaflBLAMq/srcZIHynQPQgeyvkvXnjqq0k=
++github.com/shoenig/test v0.6.4 h1:kVTaSd7WLz5WZ2IaoM0RSzRsUD+m8wRR+5qvntpn4LU=
+ github.com/sirupsen/logrus v1.2.0/go.mod h1:LxeOpSwHxABJmUn/MG1IvRgCAasNZTLOkJPxbbu5VWo=
+ github.com/sirupsen/logrus v1.4.2/go.mod h1:tLMulIdttU9McNUspp0xgXVQah82FyeX6MwdIuYE2rE=
+ github.com/sirupsen/logrus v1.6.0/go.mod h1:7uNnSEd1DgxDLC74fIahvMZmmYsHGZGEOFrfsX/uA88=
diff --git a/pkgs/by-name/ot/otel-desktop-viewer/package.nix b/pkgs/by-name/ot/otel-desktop-viewer/package.nix
index e8dc8f184435..405fd11203b4 100644
--- a/pkgs/by-name/ot/otel-desktop-viewer/package.nix
+++ b/pkgs/by-name/ot/otel-desktop-viewer/package.nix
@@ -17,7 +17,8 @@ buildGoModule rec {
   };
 
   # https://github.com/CtrlSpice/otel-desktop-viewer/issues/139
-  patches = [ ./version-0.1.4.patch ];
+  # https://github.com/NixOS/nixpkgs/issues/301925
+  patches = [ ./version-0.1.4.patch ./go-m1cpu-0.1.6.patch ];
 
   subPackages = [ "..." ];
 
