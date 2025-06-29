From: "Valentine Briese" <valentinegb@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apple-music-discord-rpc: init at 0.15.2
Date: Sun, 29 Jun 2025 18:40:44 +0000
Message-ID: <421083.patch.b5d10130996d@nixpkgs.nixlore.dev>
In-Reply-To: <421083@nixpkgs.nixlore.dev>
References: <421083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421083/commits/b5d10130996d1ce39b6e0d3fbcfea4457fa8e55b
X-GitHub-Login: valentinegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ap/apple-music-discord-rpc/package.nix    | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ap/apple-music-discord-rpc/package.nix

diff --git a/pkgs/by-name/ap/apple-music-discord-rpc/package.nix b/pkgs/by-name/ap/apple-music-discord-rpc/package.nix
new file mode 100644
index 000000000000..9e43bf62a9a8
--- /dev/null
+++ b/pkgs/by-name/ap/apple-music-discord-rpc/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  deno,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "apple-music-discord-rpc";
+  version = "0.15.2";
+
+  src = fetchFromGitHub {
+    owner = "NextFire";
+    repo = "apple-music-discord-rpc";
+    rev = finalAttrs.version;
+    hash = "sha256-o3oJq9IYlW022g8jL1nlVwkuLkrAt/rq38iHp+5eQok=";
+  };
+
+  buildInputs = [ deno ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp music-rpc.ts $out/bin
+
+    mkdir -p $out/Library/LaunchAgents
+    cp scripts/moe.yuru.music-rpc.plist $out/Library/LaunchAgents
+    /usr/bin/plutil -replace EnvironmentVariables.PATH -string "${deno}/bin:/usr/bin" $out/Library/LaunchAgents/moe.yuru.music-rpc.plist
+    /usr/bin/plutil -replace ProgramArguments -array $out/Library/LaunchAgents/moe.yuru.music-rpc.plist
+    /usr/bin/plutil -insert ProgramArguments -string "$out/bin/music-rpc.ts" -append $out/Library/LaunchAgents/moe.yuru.music-rpc.plist
+    /usr/bin/plutil -replace StandardErrorPath -string "~/Library/Logs/music-rpc.log" $out/Library/LaunchAgents/moe.yuru.music-rpc.plist
+    /usr/bin/plutil -replace WorkingDirectory -string "~/Library/Application Support/moe.yuru.music-rpc" $out/Library/LaunchAgents/moe.yuru.music-rpc.plist
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Discord RPC for Apple Music and iTunes";
+    homepage = "https://github.com/NextFire/apple-music-discord-rpc";
+    downloadPage = "https://github.com/NextFire/apple-music-discord-rpc/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/NextFire/apple-music-discord-rpc/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ valentinegb ];
+    mainProgram = "music-rpc.ts";
+    platforms = lib.platforms.darwin;
+  };
+})
