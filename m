From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/locale: Mention tzselect in docs and generated config
Date: Tue, 05 Dec 2023 14:29:38 +0000
Message-ID: <272271.patch.22a6ea01f05a@nixpkgs.nixlore.dev>
In-Reply-To: <272271@nixpkgs.nixlore.dev>
References: <272271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272271/commits/22a6ea01f05ab34457642baac23d6d9565cf9995
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/locale.nix         | 8 +++++---
 nixos/modules/installer/tools/tools.nix | 2 +-
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/config/locale.nix b/nixos/modules/config/locale.nix
index 7716e121c712..8e05a8052e4a 100644
--- a/nixos/modules/config/locale.nix
+++ b/nixos/modules/config/locale.nix
@@ -23,11 +23,13 @@ in
         type = timezone;
         example = "America/New_York";
         description = lib.mdDoc ''
-          The time zone used when displaying times and dates. See <https://en.wikipedia.org/wiki/List_of_tz_database_time_zones>
-          for a comprehensive list of possible values for this setting.
+          The time zone used when displaying times and dates.
+          Run {command}`tzselect` to interactively select a timezone for a value of this option.
+          Alternatively see <https://en.wikipedia.org/wiki/List_of_tz_database_time_zones>
+          for a comprehensive list of possible values for this option.
 
           If null, the timezone will default to UTC and can be set imperatively
-          using timedatectl.
+          using {command}`timedatectl`.
         '';
       };
 
diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 9ccc76a82c95..3f5ff217f963 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -151,7 +151,7 @@ in
         # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
         # networking.networkmanager.enable = true;  # Easiest to use and most distros use this by default.
 
-        # Set your time zone.
+        # Set your time zone, run `tzselect` to interactively select a value for this option.
         # time.timeZone = "Europe/Amsterdam";
 
         # Configure network proxy if necessary
