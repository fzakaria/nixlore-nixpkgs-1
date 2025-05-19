From: "Xano-verse" <alexcdelg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] sxwm: init 1.5 Moved from pkgs/applications/window-managers to by-name/sx as recommended in the nixpkgs-vet error from my previous PR
Date: Mon, 19 May 2025 12:09:45 +0000
Message-ID: <408696.patch.17d243d638c4@nixpkgs.nixlore.dev>
In-Reply-To: <408696@nixpkgs.nixlore.dev>
References: <408696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408696/commits/17d243d638c494d00207de6459254721236453f9
X-GitHub-Login: xan-verse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sx/sxwm/package.nix | 37 ++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/sx/sxwm/package.nix

diff --git a/pkgs/by-name/sx/sxwm/package.nix b/pkgs/by-name/sx/sxwm/package.nix
new file mode 100644
index 000000000000..4d17cae1a9b0
--- /dev/null
+++ b/pkgs/by-name/sx/sxwm/package.nix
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
