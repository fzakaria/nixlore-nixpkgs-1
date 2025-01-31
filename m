From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trdsql: init at 1.1.0
Date: Fri, 31 Jan 2025 07:02:17 +0000
Message-ID: <378213.patch.6f8174705943@nixpkgs.nixlore.dev>
In-Reply-To: <378213@nixpkgs.nixlore.dev>
References: <378213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378213/commits/6f81747059434d41c1b234e8cd667691ed019d9e
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trdsql/package.nix | 62 ++++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/tr/trdsql/package.nix

diff --git a/pkgs/by-name/tr/trdsql/package.nix b/pkgs/by-name/tr/trdsql/package.nix
new file mode 100644
index 000000000000..f65507440646
--- /dev/null
+++ b/pkgs/by-name/tr/trdsql/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "trdsql";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "noborus";
+    repo = "trdsql";
+    tag = "v${version}";
+    hash = "sha256-MkjQAOIXnydEmOFnnYrvE2TF2I0GqSrSRUAjd+/hHwc=";
+  };
+
+  vendorHash = "sha256-PoIa58vdDPYGL9mjEeudRYqPfvvr3W+fX5c+NgRIoLg=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/noborus/trdsql.Version=${version}"
+  ];
+
+  # macOS panic: open /etc/protocols: operation not permitted
+  # vendor/modernc.org/libc/libc_darwin.go import vendor/modernc.org/libc/honnef.co/go/netdb
+  # https://gitlab.com/cznic/libc/-/blob/v1.61.6/honnef.co/go/netdb/netdb.go#L697
+  # https://gitlab.com/cznic/libc/-/blob/v1.61.6/honnef.co/go/netdb/netdb.go#L733
+  # this two line read /etc/protocols and /etc/services, which is blocked by darwin sandbox
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-version";
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    expected="1,(NULL),v"
+    result=$(echo "1,,v" | $out/bin/trdsql -inull "" -onull "(NULL)" "SELECT * FROM -")
+    if [[ "$result" != "$expected" ]]; then
+      echo "Test gave '$result'. Expected: '$expected'"
+      exit 1
+    fi
+
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "CLI tool for execute SQL queries on CSV, LTSV, JSON, YAML and TBLN with various output formats";
+    homepage = "https://github.com/noborus/trdsql";
+    changelog = "https://github.com/noborus/trdsql/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ xiaoxiangmoe ];
+    mainProgram = "trdsql";
+  };
+}
