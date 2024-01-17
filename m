From: =?utf-8?q?Rafael_Gir=C3=A3o?= <git@rafael.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unFTP: init at 0.14.5
Date: Wed, 17 Jan 2024 17:08:45 +0000
Message-ID: <281588.patch.eb88b0b31dda@nixpkgs.nixlore.dev>
In-Reply-To: <281588@nixpkgs.nixlore.dev>
References: <281588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281588/commits/eb88b0b31ddaac651759b480bff5d5c50aa3c06f
X-GitHub-Login: rafaelsgirao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/unftp/default.nix  | 35 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/servers/unftp/default.nix

diff --git a/pkgs/servers/unftp/default.nix b/pkgs/servers/unftp/default.nix
new file mode 100644
index 000000000000..e92e613db8e3
--- /dev/null
+++ b/pkgs/servers/unftp/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, linux-pam
+, rustPlatform
+, fetchFromGitHub
+, buildFeatures ? [ "gnu" ]
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "unFTP";
+  version = "0.14.5";
+
+  src = fetchFromGitHub {
+    owner = "bolcom";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-CPq4CH7reS5AI145l8U1nekm2MKnmoBfVqENR9QOKF4";
+  };
+
+  #Extra cargo Build Features
+  inherit buildFeatures;
+
+  buildInputs = [
+    linux-pam
+  ];
+
+  cargoSha256 = "sha256-vFu1D2GYItVGeTmd/rwmZHM/mf4zQ3tzBLux7vb+yZ0=";
+
+  meta = with lib; {
+    description = "A FTP(S) server with a couple of twists written in Rust";
+    homepage = "https://unftp.rs";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ rafaelsgirao ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2f18b99caaed..8699d1bb9900 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26838,6 +26838,8 @@ with pkgs;
 
   system-sendmail = lowPrio (callPackage ../servers/mail/system-sendmail { });
 
+  unFTP = callPackage ../servers/unftp { };
+
   # PulseAudio daemons
 
   hsphfpd = callPackage ../servers/pulseaudio/hsphfpd.nix { };
