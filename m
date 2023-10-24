From: "Alex Auvolat" <alex@adnab.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ubdsrv: init at v1.1-rc1
Date: Tue, 24 Oct 2023 22:27:32 +0000
Message-ID: <263235.patch.ee00e82c4169@nixpkgs.nixlore.dev>
In-Reply-To: <263235@nixpkgs.nixlore.dev>
References: <263235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263235/commits/ee00e82c41698c8aa6c60f707f0763817dd980a6
X-GitHub-Login: Alexis211
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Alex Auvolat <alex@adnab.me>
Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/by-name/ub/ubdsrv/package.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/ub/ubdsrv/package.nix

diff --git a/pkgs/by-name/ub/ubdsrv/package.nix b/pkgs/by-name/ub/ubdsrv/package.nix
new file mode 100644
index 000000000000..22bc443b4148
--- /dev/null
+++ b/pkgs/by-name/ub/ubdsrv/package.nix
@@ -0,0 +1,26 @@
+{ lib, stdenv, fetchFromGitHub, autoreconfHook, pkg-config, liburing }:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ubdsrv";
+  version = "1.1-rc1";
+
+  src = fetchFromGitHub {
+    owner = "ming1";
+    repo = "ubdsrv";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-xY1iWsZKPnri1eZV/L1LWMkNtPERGofoZ1262DdcJWg=";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  buildInputs = [ liburing ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Userspace block device driver";
+    homepage = "https://github.com/ming1/ubdsrv";
+    platforms = platforms.linux;
+    maintainers = [ maintainers.AndersonTorres maintainers.lx ];
+    license = licenses.mit;
+  };
+})
