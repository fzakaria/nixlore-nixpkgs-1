From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rust-federation-tester: init at 0.5.2
Date: Tue, 22 Apr 2025 13:10:30 +0000
Message-ID: <400845.patch.fa813ababda0@nixpkgs.nixlore.dev>
In-Reply-To: <400845@nixpkgs.nixlore.dev>
References: <400845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400845/commits/fa813ababda04dbec78350475c4c14eec2e006c6
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ru/rust-federation-tester/package.nix     | 66 +++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/ru/rust-federation-tester/package.nix

diff --git a/pkgs/by-name/ru/rust-federation-tester/package.nix b/pkgs/by-name/ru/rust-federation-tester/package.nix
new file mode 100644
index 000000000000..d56faf639fd9
--- /dev/null
+++ b/pkgs/by-name/ru/rust-federation-tester/package.nix
@@ -0,0 +1,66 @@
+{
+  rustPlatform,
+  fetchFromGitHub,
+  lib,
+  nixosTests,
+  cacert,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rust-federation-tester";
+  version = "0.5.2";
+
+  src = fetchFromGitHub {
+    owner = "MTRNord";
+    repo = "rust-federation-tester";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-KHRG+5AeK7h7k7LoTtcIjGmPYlVcV2ZwpJN8iDsBfHg=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  cargoHash = "sha256-nTcE8eqQO0CFdeH0jjT6m1fd4qhG7e/CDpdZHkBq9f8=";
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+  cargoBuildFlags = [
+    "-p"
+    "rust-federation-tester"
+    "-p"
+    "migration"
+  ];
+
+  nativeCheckInputs = [ cacert ];
+
+  checkFlags = map (test: "--skip=${test}") [
+    # Tests depending on network access
+    "test_generate_json_report_ipv4_only_server"
+    "test_generate_json_report_known_bad_servers"
+    "test_generate_json_report_known_good_servers"
+    "test_generate_json_report_valid_domain"
+    "test_generate_json_report_with_port"
+    "test_lookup_server_well_known_valid"
+    "test_matrix_fed_srv_resolution_4msc4040"
+    "test_matrix_srv_resolution_4s"
+    "test_step2_explicit_port"
+    "test_step3b_wellknown_explicit_port"
+    "test_step3c_wellknown_matrix_fed_srv"
+    "test_step3c_wellknown_matrix_srv"
+    "test_step3d_wellknown_default_port"
+    "test_step6_wellknown_fails_default_port"
+    "test_generate_report"
+    "test_concurrent_requests"
+  ];
+
+  passthru.tests = {
+    inherit (nixosTests) matrix-synapse;
+  };
+
+  meta = {
+    description = "Matrix-Federation-Tester in Rust";
+    homepage = "https://connectivity-tester.mtrnord.blog/";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ ma27 ];
+    platforms = lib.platforms.linux;
+    mainProgram = "rust-federation-tester";
+  };
+})
