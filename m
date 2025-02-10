From: "Harry Posner" <harryposner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] osc: init at 0.4.7
Date: Mon, 10 Feb 2025 00:23:10 +0000
Message-ID: <380765.patch.4f81f4ebebc8@nixpkgs.nixlore.dev>
In-Reply-To: <380765@nixpkgs.nixlore.dev>
References: <380765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380765/commits/4f81f4ebebc8e5d4d102bbeab5534f1f701c918e
X-GitHub-Login: harryposner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osc/package.nix | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/os/osc/package.nix

diff --git a/pkgs/by-name/os/osc/package.nix b/pkgs/by-name/os/osc/package.nix
new file mode 100644
index 000000000000..24078c23e5a8
--- /dev/null
+++ b/pkgs/by-name/os/osc/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "osc";
+  version = "0.4.7";
+
+  src = fetchFromGitHub {
+    owner = "theimpostor";
+    repo = "osc";
+    tag = "v${version}";
+    hash = "sha256-MfEBbYT99tEtlOMmdl3iq2d07KYsN1tu5tDRFW3676g=";
+  };
+
+  vendorHash = "sha256-POtQWIjPObsfa3YZ1dLZgedZFUcc4HeTWjU20AucoKc=";
+
+  meta = {
+    description = "Command line tool to access the system clipboard from anywhere using the ANSI OSC52 sequence";
+    longDescription = ''
+      osc provides the commands osc copy, which copies stdin to the system clipboard, and osc paste, which outputs system clipboard contents to stdout.
+      System clipboard access includes writing (i.e. copy) and reading (i.e. paste), even while logged into a remote machine via ssh.
+    '';
+    homepage = "https://github.com/theimpostor/osc";
+    changelog = "https://github.com/theimpostor/osc/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ harryposner ];
+    mainProgram = "osc";
+  };
+}
