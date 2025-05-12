From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlspool: init at 0.9.7
Date: Mon, 12 May 2025 22:33:44 +0000
Message-ID: <406600.patch.f98793419d93@nixpkgs.nixlore.dev>
In-Reply-To: <406600@nixpkgs.nixlore.dev>
References: <406600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406600/commits/f98793419d936c5034f69e7ca8081eccbf8bf80c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NGI project.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/tl/tlspool/package.nix | 70 +++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/tl/tlspool/package.nix

diff --git a/pkgs/by-name/tl/tlspool/package.nix b/pkgs/by-name/tl/tlspool/package.nix
new file mode 100644
index 000000000000..4671c258b5ef
--- /dev/null
+++ b/pkgs/by-name/tl/tlspool/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  pkg-config,
+  arpa2cm,
+  arpa2common,
+  db,
+  gnutls,
+  ldns,
+  libkrb5,
+  libtasn1,
+  openldap,
+  p11-kit,
+  quickder,
+  unbound,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tlspool";
+  version = "0.9.7";
+
+  src = fetchFromGitLab {
+    owner = "arpa2";
+    repo = "tlspool";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nODnRoFlgCTtBjPief9SkVlLgD3g+2zbwM0V9pt3Crk=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    libkrb5
+  ];
+
+  buildInputs = [
+    arpa2cm
+    arpa2common
+    db
+    gnutls
+    ldns
+    libkrb5
+    libtasn1
+    openldap
+    p11-kit
+    quickder
+    unbound
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "TLS daemon with PKCS #11 backend";
+    homepage = "https://gitlab.com/arpa2/tlspool";
+    changelog = "https://gitlab.com/arpa2/tlspool/-/blob/v${finalAttrs.version}/CHANGES";
+    license = with lib.licenses; [
+      gpl3Plus # daemon
+      cc-by-sa-40 # docs
+      bsd2 # userspace
+    ];
+    teams = with lib.teams; [ ngi ];
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+    platforms = lib.platforms.linux;
+    mainProgram = "tlsserver";
+  };
+})
