From: "Valentin B" <703631+beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulloak: init at 0.5.4
Date: Fri, 17 Nov 2023 13:19:10 +0000
Message-ID: <268113.patch.47d0bc0060d7@nixpkgs.nixlore.dev>
In-Reply-To: <268113@nixpkgs.nixlore.dev>
References: <268113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268113/commits/47d0bc0060d7f9d4d213729193bbc4d3321771c9
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulloak/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/bu/bulloak/package.nix

diff --git a/pkgs/by-name/bu/bulloak/package.nix b/pkgs/by-name/bu/bulloak/package.nix
new file mode 100644
index 000000000000..f9bd96f56538
--- /dev/null
+++ b/pkgs/by-name/bu/bulloak/package.nix
@@ -0,0 +1,29 @@
+{ lib
+, fetchFromGitHub
+, rustPlatform
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "bulloak";
+  version = "0.5.4";
+
+  src = fetchFromGitHub {
+    owner = "alexfertel";
+    repo = "bulloak";
+    rev = "v${version}";
+    hash = "sha256-lUTMQMBqCezuUsfvuYSCBFsokoY3bPoJDGWL90EjVqY=";
+  };
+
+  cargoHash = "sha256-LH96e/dBbv4J7g7wzh3/vL+PzZn779zUMBgio6w3rJw=";
+
+  # tests run in CI on the source repo
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A Solidity test generator based on the Branching Tree Technique";
+    homepage = "https://github.com/alexfertel/bulloak";
+    license = with licenses; [ mit asl20 ];
+    mainProgram = "bulloak";
+    maintainers = with maintainers; [ beeb ];
+  };
+}
