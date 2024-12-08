From: "countingbeeps" <gamedungeon@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python312Packages.ip2location: init at 8.10.4
Date: Sun, 08 Dec 2024 01:58:32 +0000
Message-ID: <363017.patch.1bcc306ac0d3@nixpkgs.nixlore.dev>
In-Reply-To: <363017@nixpkgs.nixlore.dev>
References: <363017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363017/commits/1bcc306ac0d3d8a5d062400611612014890bef4c
X-GitHub-Login: GameDungeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ip2location/default.nix    | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/ip2location/default.nix

diff --git a/pkgs/development/python-modules/ip2location/default.nix b/pkgs/development/python-modules/ip2location/default.nix
new file mode 100644
index 000000000000..27d3d0d71da1
--- /dev/null
+++ b/pkgs/development/python-modules/ip2location/default.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+}:
+
+buildPythonPackage rec {
+  pname = "ip2location";
+  version = "8.10.4";
+
+  src = fetchFromGitHub {
+    owner = "chrislim2888";
+    repo = "ip2location-python";
+    rev = "refs/tags/${version}";
+    hash = "sha256-KQScfP+1xLx+c7dC+S0bodx6qV/86gQQGlLOc0Bn8jo=";
+  };
+
+  pythonImportsCheck = [ "IP2Location" ];
+
+  meta = {
+    description = "This is a IP2Location Python library that enables the user to find the country, region or state,
+    city, latitude and longitude, ZIP code, time zone, Internet Service Provider (ISP) or company name, domain name,
+    net speed, area code, weather station code, weather station name, mobile country code (MCC), mobile network code (MNC)
+    and carrier brand, elevation, usage type, address type and IAB category by IP address or hostname originates from.";
+    homepage = "https://github.com/chrislim2888/IP2Location-Python";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gamedungeon ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b5ae64eb2c51..bf53dda7a053 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6568,6 +6568,8 @@ self: super: with self; {
 
   iowait = callPackage ../development/python-modules/iowait { };
 
+  ip2location = callPackage ../development/python-modules/ip2location { };
+
   ipadic = callPackage ../development/python-modules/ipadic { };
 
   ipaddr = callPackage ../development/python-modules/ipaddr { };
