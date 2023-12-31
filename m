From: "D3vil0p3r" <crazysnob@live.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msfpc: init at unstable-2021-01-07
Date: Sun, 31 Dec 2023 01:36:50 +0000
Message-ID: <277824.patch.d6af629e486d@nixpkgs.nixlore.dev>
In-Reply-To: <277824@nixpkgs.nixlore.dev>
References: <277824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277824/commits/d6af629e486d7481300789cf5c2b6d64a2956e58
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be added in https://github.com/NixOS/nixpkgs/pull/185046

If possible, please backport to stable (23.11).
---
 pkgs/by-name/ms/msfpc/package.nix | 40 +++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/ms/msfpc/package.nix

diff --git a/pkgs/by-name/ms/msfpc/package.nix b/pkgs/by-name/ms/msfpc/package.nix
new file mode 100644
index 000000000000..91dc9adcee2b
--- /dev/null
+++ b/pkgs/by-name/ms/msfpc/package.nix
@@ -0,0 +1,40 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, metasploit
+}:
+
+stdenv.mkDerivation rec {
+  pname = "msfpc";
+  version = "unstable-2021-01-07";
+
+  src = fetchFromGitHub {
+    owner = "g0tmi1k";
+    repo = "msfpc";
+    rev = "8007ef2142e43dc5e97edf84f40ac012f94a3e8f";
+    hash = "sha256-/FNhQcjIEIzB+wRKF2e3eYEnuVrl0egBZvjZidCwvHg=";
+  };
+
+  postPatch = ''
+    patchShebangs msfpc.sh
+  '';
+
+  buildInputs = [ metasploit ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    chmod +x msfpc.sh
+    cp msfpc.sh $out/bin/${pname}
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/g0tmi1k/msfpc";
+    description = "A wrapper to generate multiple types of payloads";
+    maintainers = with maintainers; [ d3vil0p3r ];
+    platforms = platforms.linux ++ platforms.darwin;
+    license = licenses.mit;
+    mainProgram = "msfpc";
+  };
+}
