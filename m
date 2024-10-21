From: "Elliot Cameron" <nixpkgs-commits@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] remctl: init at 3.18
Date: Mon, 21 Oct 2024 10:31:20 +0000
Message-ID: <350206.patch.4225f640ef7a@nixpkgs.nixlore.dev>
In-Reply-To: <350206@nixpkgs.nixlore.dev>
References: <350206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350206/commits/4225f640ef7a92272a9bf3ca7f264651ce512123
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remctl/package.nix | 62 ++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/re/remctl/package.nix

diff --git a/pkgs/by-name/re/remctl/package.nix b/pkgs/by-name/re/remctl/package.nix
new file mode 100644
index 000000000000..b354440de81a
--- /dev/null
+++ b/pkgs/by-name/re/remctl/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  libevent,
+  krb5,
+  openssl,
+  perl,
+  pkg-config,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "remctl";
+  version = "3.18";
+
+  src = fetchFromGitHub {
+    owner = "rra";
+    repo = "remctl";
+    rev = "release/${finalAttrs.version}";
+    hash = "sha256-4KzNhFswNTwcXrDBAfRyr502zwRQ3FACV8gDfBm7M0A=";
+  };
+
+  # Fix references to /usr/bin/perl in tests and
+  # disable acl/localgroup test that does not work in sandbox.
+  postPatch = ''
+    patchShebangs tests
+    sed -i '\,server/acl/localgroup,d' tests/TESTS
+  '';
+
+  nativeBuildInputs = [
+    autoreconfHook
+    perl
+    pkg-config
+  ];
+
+  buildInputs = [
+    krb5
+    libevent
+    openssl
+  ];
+
+  # Invokes pod2man to create man pages required by Makefile.
+  preConfigure = ''
+    ./bootstrap
+  '';
+
+  makeFlags = [
+    "LD=$(CC)"
+    "REMCTL_PERL_FLAGS='--prefix=$(out)'"
+    "REMCTL_PYTHON_INSTALL='--prefix=$(out)'"
+  ];
+
+  checkTarget = "check-local";
+
+  meta = with lib; {
+    description = "Remote execution tool";
+    homepage = "https://www.eyrie.org/~eagle/software/remctl";
+    mainProgram = "remctl";
+    license = licenses.mit;
+    maintainers = teams.deshaw.members;
+  };
+})
