From: "Justin Rubek" <25621857+justinrubek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] rain-bittorrent: init at 1.30.0
Date: Sat, 17 Aug 2024 20:31:54 +0000
Message-ID: <335455.patch.ce97cf12501e@nixpkgs.nixlore.dev>
In-Reply-To: <335455@nixpkgs.nixlore.dev>
References: <335455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335455/commits/ce97cf12501e420538ea15e758c6f6d086e6aeff
X-GitHub-Login: justinrubek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rain-bittorrent/package.nix | 27 +++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ra/rain-bittorrent/package.nix

diff --git a/pkgs/by-name/ra/rain-bittorrent/package.nix b/pkgs/by-name/ra/rain-bittorrent/package.nix
new file mode 100644
index 000000000000..469fe096db0f
--- /dev/null
+++ b/pkgs/by-name/ra/rain-bittorrent/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule {
+  pname = "rain";
+  version = "1.30.0";
+
+  src = fetchFromGitHub {
+    owner = "cenkalti";
+    repo = "rain";
+    rev = "v1.13.0";
+    sha256 = "sha256-pz20vhr3idXja7wYIdVr1dosSpqYiQfeho66rqd718I=";
+  };
+
+  vendorHash = "sha256-40DK0D9TRJDfrMbBJNpcNzvjKb/uXN/Yz5Bb7oXBh+E=";
+
+  meta = with lib; {
+    description = "BitTorrent client and library in Go";
+    homepage = "https://github.com/cenkalti/rain";
+    license = licenses.mit;
+    maintainers = with maintainers; [ justinrubek ];
+    mainProgram = "rain";
+  };
+}
