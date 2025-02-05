From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnstap: init at 0.4.0
Date: Wed, 05 Feb 2025 09:52:37 +0000
Message-ID: <379552.patch.ba19afabbd55@nixpkgs.nixlore.dev>
In-Reply-To: <379552@nixpkgs.nixlore.dev>
References: <379552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379552/commits/ba19afabbd55dd324cddabbc6a172aaab5f50d62
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnstap/package.nix | 47 ++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/dn/dnstap/package.nix

diff --git a/pkgs/by-name/dn/dnstap/package.nix b/pkgs/by-name/dn/dnstap/package.nix
new file mode 100644
index 000000000000..ec767eb33c93
--- /dev/null
+++ b/pkgs/by-name/dn/dnstap/package.nix
@@ -0,0 +1,47 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  lib,
+  stdenv,
+}:
+buildGoModule rec {
+  pname = "dnstap";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "dnstap";
+    repo = "golang-dnstap";
+    tag = "v${version}";
+    hash = "sha256-GmwHJ6AQ4HcPEFNeodKqJe/mYE1Fa95hRiQWoka/nv4=";
+  };
+
+  vendorHash = "sha256-xDui88YgLqIETIR34ZdqT6Iz12v+Rdf6BssAIXgaMLU=";
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = ''
+    installManPage dnstap/dnstap.8
+  '';
+
+  meta = {
+    description = "Structured DNS server events decoding utility";
+    longDescription = ''
+      dnstap implements an encoding format for DNS server events. It uses a
+      lightweight framing on top of event payloads encoded using Protocol
+      Buffers and is transport neutral.
+
+      dnstap can represent internal state inside a DNS server that is difficult
+      to obtain using techniques based on traditional packet capture or
+      unstructured textual format logging.
+    '';
+    homepage = "https://dnstap.info";
+    changelog = "https://github.com/dnstap/golang-dnstap/releases/tag/${src.rev}";
+    license = lib.licenses.asl20;
+    broken = stdenv.isDarwin;
+    maintainers = [ lib.maintainers.azahi ];
+    mainProgram = "dnstap";
+  };
+}
