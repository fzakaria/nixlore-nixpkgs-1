From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] basicswap: init at 0.14.3
Date: Thu, 30 Jan 2025 22:45:26 +0000
Message-ID: <378144.patch.dfa342cf640a@nixpkgs.nixlore.dev>
In-Reply-To: <378144@nixpkgs.nixlore.dev>
References: <378144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378144/commits/dfa342cf640afbf81b4acd41cfe672479b29134b
X-GitHub-Login: coat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/basicswap/package.nix | 104 ++++++++++++++++++++++++++
 1 file changed, 104 insertions(+)
 create mode 100644 pkgs/by-name/ba/basicswap/package.nix

diff --git a/pkgs/by-name/ba/basicswap/package.nix b/pkgs/by-name/ba/basicswap/package.nix
new file mode 100644
index 000000000000..e8ecd5a406db
--- /dev/null
+++ b/pkgs/by-name/ba/basicswap/package.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  linkFarm,
+  secp256k1,
+  particl-core,
+  bitcoind,
+  namecoind,
+  monero-cli,
+  wownero,
+}:
+
+let
+  secp256k1_anonswap = secp256k1.overrideAttrs (old: {
+    src = fetchFromGitHub {
+      owner = "tecnovert";
+      repo = "secp256k1";
+      rev = "fd8b63ccf8bcb48358a42c456f34e2488a55a688";
+      hash = "sha256-/bmKZRBBjirI4YqRKfzoxdAt6UVoWHmrNQQHX7l+eH8=";
+    };
+    configureFlags = old.configureFlags ++ [
+      "--enable-experimental"
+      "--enable-module-ed25519"
+      "--enable-module-generator"
+      "--enable-module-dleag"
+      "--enable-module-ecdsaotves"
+    ];
+  });
+  coincurve-anonswap =
+    (python3Packages.coincurve.override {
+      secp256k1 = secp256k1_anonswap;
+    }).overrideAttrs
+      (old: {
+        src = fetchFromGitHub {
+          owner = "tecnovert";
+          repo = "coincurve";
+          rev = "932366c9d4d8e487162b5c1b2a2d9693e24e0483";
+          hash = "sha256-zOekPmP1zR/S+zxq/7OrEz24k8SInlsB+wJ8kPlmqe4=";
+        };
+      });
+  bindir = linkFarm "bindir" (
+    lib.mapAttrs (_: p: "${lib.getBin p}/bin") {
+      particl = particl-core;
+      bitcoin = bitcoind;
+      namecoin = namecoind;
+      monero = monero-cli;
+      wownero = wownero;
+      #TODO: add pivx after it's not broken
+    }
+  );
+in
+python3Packages.buildPythonApplication rec {
+  pname = "basicswap";
+  version = "0.14.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "basicswap";
+    repo = "basicswap";
+    tag = "v${version}";
+    hash = "sha256-Ay7MQJdbPDjbtfaIWsegu01KIjlKQqdqH3MomYW7KGc=";
+  };
+
+  postPatch = ''
+    substituteInPlace basicswap/config.py --replace-fail 'os.path.join("~", ".basicswap", "bin")' '"${bindir}"'
+    substituteInPlace basicswap/bin/prepare.py \
+      --replace-fail "bin_dir = None" "bin_dir = '${bindir}'" \
+      --replace-fail "no_cores = False" "no_cores = True"
+  '';
+
+  build-system = with python3Packages; [
+    hatchling
+  ];
+
+  dependencies = with python3Packages; [
+    coincurve-anonswap
+    wheel
+    pyzmq
+    protobuf
+    sqlalchemy_1_4
+    python-gnupg
+    jinja2
+    pycryptodome
+    pysocks
+    mnemonic
+  ];
+
+  postInstall = ''
+    install -Dm755 scripts/createoffers.py $out/bin/basicswap-createoffers
+  '';
+
+  doCheck = false;
+
+  passthru.bindir = bindir;
+
+  meta = with lib; {
+    description = "Basic Atomic Swap Proof of Concept";
+    homepage = "https://basicswapdex.com";
+    license = licenses.mit;
+    maintainers = with maintainers; [ linsui ];
+    mainProgram = "basicswap-run";
+  };
+}
