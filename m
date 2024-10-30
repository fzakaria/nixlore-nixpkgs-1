From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nezha: init at 0.20.13
Date: Wed, 30 Oct 2024 11:16:50 +0000
Message-ID: <352354.patch.1ef53f5fc09b@nixpkgs.nixlore.dev>
In-Reply-To: <352354@nixpkgs.nixlore.dev>
References: <352354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352354/commits/1ef53f5fc09bd33b6c7f7f76372b92bf179b4336
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nezha/dbip.patch  | 36 ++++++++++++++++++
 pkgs/by-name/ne/nezha/package.nix | 62 +++++++++++++++++++++++++++++++
 2 files changed, 98 insertions(+)
 create mode 100644 pkgs/by-name/ne/nezha/dbip.patch
 create mode 100644 pkgs/by-name/ne/nezha/package.nix

diff --git a/pkgs/by-name/ne/nezha/dbip.patch b/pkgs/by-name/ne/nezha/dbip.patch
new file mode 100644
index 000000000000..feb13ebf6dd7
--- /dev/null
+++ b/pkgs/by-name/ne/nezha/dbip.patch
@@ -0,0 +1,36 @@
+diff --git a/pkg/geoip/geoip.go b/pkg/geoip/geoip.go
+index 6d913b9..13be7f5 100644
+--- a/pkg/geoip/geoip.go
++++ b/pkg/geoip/geoip.go
+@@ -19,10 +19,12 @@ var (
+ )
+ 
+ type IPInfo struct {
+-	Country       string `maxminddb:"country"`
+-	CountryName   string `maxminddb:"country_name"`
+-	Continent     string `maxminddb:"continent"`
+-	ContinentName string `maxminddb:"continent_name"`
++	Country struct {
++		IsoCode string `maxminddb:"iso_code"`
++	} `maxminddb:"country"`
++	Continent struct {
++		Code string `maxminddb:"code"`
++	} `maxminddb:"continent"`
+ }
+ 
+ func init() {
+@@ -44,10 +46,10 @@ func Lookup(ip net.IP, record *IPInfo) (string, error) {
+ 		return "", err
+ 	}
+ 
+-	if record.Country != "" {
+-		return strings.ToLower(record.Country), nil
+-	} else if record.Continent != "" {
+-		return strings.ToLower(record.Continent), nil
++	if record.Country.IsoCode != "" {
++		return strings.ToLower(record.Country.IsoCode), nil
++	} else if record.Continent.Code != "" {
++		return strings.ToLower(record.Continent.Code), nil
+ 	}
+ 
+ 	return "", fmt.Errorf("IP not found")
diff --git a/pkgs/by-name/ne/nezha/package.nix b/pkgs/by-name/ne/nezha/package.nix
new file mode 100644
index 000000000000..a38a518a33fd
--- /dev/null
+++ b/pkgs/by-name/ne/nezha/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  dbip-country-lite,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "nezha";
+  version = "0.20.13";
+
+  src = fetchFromGitHub {
+    owner = "naiba";
+    repo = "nezha";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-fJvL2cESQoiW93aj2RHPyZXvP8246Mf8hIRiP/DSRRY=";
+  };
+
+  postPatch = ''
+    cp ${dbip-country-lite.mmdb} pkg/geoip/geoip.db
+  '';
+
+  patches = [
+    # Nezha originally used ipinfo.mmdb to provide geoip query feature.
+    # Unfortunately, ipinfo.mmdb must be downloaded with token.
+    # Therefore, we patch the nezha to use dbip-country-lite.mmdb in nixpkgs.
+    ./dbip.patch
+  ];
+
+  vendorHash = "sha256-SYefkgc0CsAEdkL7rxu9fpz7dpBnx1LwabIadUeOKco=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/naiba/nezha/service/singleton.Version=${version}"
+  ];
+
+  checkFlags = "-skip=^TestSplitDomainSOA$";
+
+  postInstall = ''
+    mv $out/bin/dashboard $out/bin/nezha
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Self-hosted, lightweight server and website monitoring and O&M tool";
+    homepage = "https://github.com/naiba/nezha";
+    changelog = "https://github.com/naiba/nezha/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ moraxyc ];
+    mainProgram = "nezha";
+  };
+}
