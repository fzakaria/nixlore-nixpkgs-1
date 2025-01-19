From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mastodon: set supportedArchitectures in yarn cache
Date: Sun, 19 Jan 2025 04:59:15 +0000
Message-ID: <374960.patch.47faa307e5fe@nixpkgs.nixlore.dev>
In-Reply-To: <374960@nixpkgs.nixlore.dev>
References: <374960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374960/commits/47faa307e5fec39e7e8df10f971ce2c3615e51fb
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current main versions of mastodon and forks (e.g. glitch-soc)
include architecture-specific prebuilts in their yarn.lock.
This change forces yarn to download the x86_64-linux and aarch64-linux
versions of the prebuilts on both platforms, keeping the output hash
consistent.
---
 pkgs/servers/mastodon/yarn.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/mastodon/yarn.nix b/pkgs/servers/mastodon/yarn.nix
index 3fb4018906d2..e38eb739737f 100644
--- a/pkgs/servers/mastodon/yarn.nix
+++ b/pkgs/servers/mastodon/yarn.nix
@@ -22,6 +22,9 @@ stdenvNoCC.mkDerivation {
     export HOME=$(mktemp -d)
     export YARN_ENABLE_TELEMETRY=0
 
+    yarn config set --json supportedArchitectures.os '[ "linux" ]'
+    yarn config set --json supportedArchitectures.cpu '[ "arm64", "x64", "ia32" ]'
+
     cache="$(yarn config get cacheFolder)"
     yarn install --immutable --mode skip-build
 
