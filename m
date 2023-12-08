From: =?utf-8?q?Ga=C3=ABl_Reyrol?= <me@gaelreyrol.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pint: init at 0.51.0
Date: Fri, 08 Dec 2023 15:40:56 +0000
Message-ID: <272939.patch.3b9470078c77@nixpkgs.nixlore.dev>
In-Reply-To: <272939@nixpkgs.nixlore.dev>
References: <272939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272939/commits/3b9470078c77edf1c456335b0e7e7eb9c871e58b
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pint/package.nix | 71 ++++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/pi/pint/package.nix

diff --git a/pkgs/by-name/pi/pint/package.nix b/pkgs/by-name/pi/pint/package.nix
new file mode 100644
index 000000000000..2885e5fe6413
--- /dev/null
+++ b/pkgs/by-name/pi/pint/package.nix
@@ -0,0 +1,71 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, makeWrapper
+, curl
+, perl
+, git
+, nix-update-script
+, testers
+, pint
+}:
+
+buildGoModule rec {
+  pname = "pint";
+  version = "0.51.0";
+
+  src = fetchFromGitHub {
+    owner = "cloudflare";
+    repo = "pint";
+    rev = "v${version}";
+    hash = "sha256-d3KZPPeQJBqdrr81YLusYHc5jLChC1Rf5SYeP/QMeo8=";
+  };
+
+  vendorHash = "sha256-9tJL33Qtu0xAmRnAP0BwM6CIfGs+GEG864e89XrpfLM=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  subPackages = [ "cmd/pint" ];
+
+  CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${version}"
+    "-X=main.commit=${src.rev}"
+  ];
+
+  preCheck = ''
+    substituteInPlace internal/git/git.go \
+      --replace '.Command("git"' '.Command("${lib.getExe git}"'
+
+    substituteInPlace cmd/pint/tests/* \
+      --replace 'curl ' '${lib.getExe curl} ' \
+      --replace 'perl' '${lib.getExe perl}' \
+      --replace 'exec git' 'exec ${lib.getExe git}'
+  '';
+
+
+  postInstall = ''
+    wrapProgram $out/bin/pint \
+      --prefix PATH : ${lib.makeBinPath [ git ]}
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = pint;
+      command = "pint version";
+    };
+  };
+
+  meta = with lib; {
+    changelog = "https://github.com/cloudflare/pint/releases/tag/${src.rev}";
+    description = "Prometheus rule linter/validator";
+    homepage = "https://github.com/cloudflare/pint";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ gaelreyrol ];
+    mainProgram = "pint";
+  };
+}
