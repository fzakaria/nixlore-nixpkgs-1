From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.jaxlib: expose bazel-build in passthru
Date: Mon, 01 Jul 2024 00:35:58 +0000
Message-ID: <323681.patch.ed48cec6fbd3@nixpkgs.nixlore.dev>
In-Reply-To: <323681@nixpkgs.nixlore.dev>
References: <323681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323681/commits/ed48cec6fbd31d4ea43e459b138ac5aa80f6fed3
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...because jaxlib.src is cast into a string
---
 pkgs/development/python-modules/jaxlib/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
index 42230616b60d..0c8d2e1e76c8 100644
--- a/pkgs/development/python-modules/jaxlib/default.nix
+++ b/pkgs/development/python-modules/jaxlib/default.nix
@@ -478,4 +478,9 @@ buildPythonPackage {
   # Without it there are complaints about libcudart.so.11.0 not being found
   # because RPATH path entries added above are stripped.
   dontPatchELF = cudaSupport;
+
+  passthru = {
+    # Note "bazel.*.tar.gz" can be accessed as `jaxlib.bazel-build.deps`
+    inherit bazel-build;
+  };
 }
