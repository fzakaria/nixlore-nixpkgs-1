From: "Vasissualiyp" <vpustovoit@cita.utoronto.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] makedepf90: init at 1.0.0
Date: Tue, 18 Jun 2024 14:58:58 +0000
Message-ID: <320807.patch.4298aa0f7b14@nixpkgs.nixlore.dev>
In-Reply-To: <320807@nixpkgs.nixlore.dev>
References: <320807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320807/commits/4298aa0f7b14d3bb2a26ce80491b0e4aa3a2d0a4
X-GitHub-Login: Vasissualiyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/makedepf90/package.nix | 40 ++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ma/makedepf90/package.nix

diff --git a/pkgs/by-name/ma/makedepf90/package.nix b/pkgs/by-name/ma/makedepf90/package.nix
new file mode 100644
index 000000000000..effc086b2d83
--- /dev/null
+++ b/pkgs/by-name/ma/makedepf90/package.nix
@@ -0,0 +1,40 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, gcc
+, flex
+, bison
+, autoconf
+}:
+
+stdenv.mkDerivation rec {
+  pname = "makedepf90";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "outpaddling";
+    repo = "makedepf90";
+    rev = "1f3ba6915a4289e6b421d873e84bdb86c224a4dc";
+    hash = "sha256-OidEbv4S+5vDprX1fhbUWX9o6eFzh+gW3v62xdkhrK4=";
+  };
+
+  buildInputs = [ gcc bison flex ];
+
+  nativeBuildInputs = [ autoconf ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 -t $out/bin/ makedepf90
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Generate make dependencies for Fortran code";
+    mainProgram = "makedepf90";
+    homepage = "https://github.com/outpaddling/makedepf90";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ vasissualiyp ];
+  };
+}
