From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] signaldctl: drop
Date: Sun, 18 May 2025 19:45:47 +0000
Message-ID: <408483.patch.8e140286aad4@nixpkgs.nixlore.dev>
In-Reply-To: <408483@nixpkgs.nixlore.dev>
References: <408483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408483/commits/8e140286aad4116134c7ae36288af4276bcaf848
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1cfcd51cf1414545089c034e7d24a49650c1be4e)
---
 pkgs/by-name/si/signaldctl/package.nix | 42 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 pkgs/by-name/si/signaldctl/package.nix

diff --git a/pkgs/by-name/si/signaldctl/package.nix b/pkgs/by-name/si/signaldctl/package.nix
deleted file mode 100644
index 59e1984f4d71..000000000000
--- a/pkgs/by-name/si/signaldctl/package.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitLab,
-  gitUpdater,
-}:
-
-buildGoModule rec {
-  pname = "signaldctl";
-  version = "0.6.1";
-  src = fetchFromGitLab {
-    owner = "signald";
-    repo = "signald-go";
-    rev = "v${version}";
-    hash = "sha256-lMJyr4BPZ8V2f//CUkr7CVQ6o8nRyeLBHMDEyLcHSgQ=";
-  };
-
-  vendorHash = "sha256-LGIWAVhDJCg6Ox7U4ZK15K8trjsvSZm4/0jNpIDmG7I=";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    # install only the binary and not any intermediate artifacts like
-    # `generators` which is only used during build
-    cp "$GOPATH/bin/signaldctl" $out/bin
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "v";
-  };
-
-  meta = with lib; {
-    description = "Golang library for communicating with signald";
-    mainProgram = "signaldctl";
-    homepage = "https://signald.org/signaldctl/";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ colinsane ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ebedfa043039..453337a04aef 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1698,6 +1698,7 @@ mapAliases {
   shell-hist = throw "'shell-hist' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   shipyard = jumppad; # Added 2023-06-06
   siduck76-st = st-snazzy; # Added 2024-12-24
+  signaldctl = throw "'signaldctl' has been removed due to lack of upstream maintenance"; # Added 2025-05-17
   signal-desktop-beta = throw "signal-desktop-beta has been removed to make the signal-desktop package easier to maintain";
   signal-desktop-source = lib.warnOnInstantiate "'signal-desktop-source' is now exposed at 'signal-desktop'." signal-desktop; # Added 2025-04-16
   silc_server = throw "'silc_server' has been removed because it is unmaintained"; # Added 2025-05-12
