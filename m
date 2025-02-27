From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libredirect: log that hook is being activated
Date: Thu, 27 Feb 2025 18:26:08 +0000
Message-ID: <385613.patch.7ab5218d3eec@nixpkgs.nixlore.dev>
In-Reply-To: <385613@nixpkgs.nixlore.dev>
References: <385613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385613/commits/7ab5218d3eec21d9b1b5f435914f820ecc8fc404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libredirect/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libredirect/package.nix b/pkgs/by-name/li/libredirect/package.nix
index ebc52708dded..01b68506a7f6 100644
--- a/pkgs/by-name/li/libredirect/package.nix
+++ b/pkgs/by-name/li/libredirect/package.nix
@@ -104,6 +104,7 @@ else
         # Provide a setup hook that injects our library into every process.
         mkdir -p "$hook/nix-support"
         cat <<SETUP_HOOK > "$hook/nix-support/setup-hook"
+        echo "Setting up libredirect"
         ${
           if stdenv.hostPlatform.isDarwin then
             ''
