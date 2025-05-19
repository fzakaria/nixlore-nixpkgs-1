From: "Xano-verse" <alexcdelg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/21] sxwm: init 1.5 New package to add, is a window manager. https://github.com/uint23/sxwm
Date: Mon, 19 May 2025 12:09:41 +0000
Message-ID: <408696.patch.9e734238c548@nixpkgs.nixlore.dev>
In-Reply-To: <408696@nixpkgs.nixlore.dev>
References: <408696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408696/commits/9e734238c548cc1b91ae7f9061943cf02d899a3a
X-GitHub-Login: xan-verse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../window-managers/sxwm/default.nix          | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/applications/window-managers/sxwm/default.nix

diff --git a/pkgs/applications/window-managers/sxwm/default.nix b/pkgs/applications/window-managers/sxwm/default.nix
new file mode 100644
index 000000000000..4d17cae1a9b0
--- /dev/null
+++ b/pkgs/applications/window-managers/sxwm/default.nix
@@ -0,0 +1,37 @@
+{
+	lib,
+	stdenv,
+	fetchFromGitHub,
+	libX11,
+	libXinerama,
+	libXcursor,
+}:
+
+stdenv.mkDerivation rec {
+	pname = "sxwm";
+	version = "1.5";
+
+	src = fetchFromGitHub {
+		owner = "uint23";
+		repo = "sxwm";
+		rev = "v${version}";
+		sha256 = "sha256-CMqVAHrW5oluTmB/DHg65wf8NCSX5fksH/L+GQXZV+o=";
+	};
+
+	buildInputs = [
+		libX11
+		libXinerama
+		libXcursor
+	];
+
+	installPhase = "make install PREFIX=$out";
+
+	meta = with lib; {
+		homepage = "https://github.com/uint23/sxwm";
+		description = "Minimal. Fast. Configurable. Tiling Window Manager for X11";
+		license = licenses.mit;
+		maintainers = [ maintainers.Xano-verse ];
+		platforms = platforms.unix;
+	};
+}	
+	
