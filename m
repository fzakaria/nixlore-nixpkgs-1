From: "Jack Wilsdon" <jack@wilsdon.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] switch-to-configuration-ng: correctly handle template instances with '.' in name
Date: Sun, 04 Feb 2024 02:57:49 +0000
Message-ID: <286202.patch.b46fde32cda7@nixpkgs.nixlore.dev>
In-Reply-To: <286202@nixpkgs.nixlore.dev>
References: <286202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286202/commits/b46fde32cda7e5d80760435cdd5ff790b6af01b4
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
index 61932cb55591..399ad7653b86 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
@@ -1108,7 +1108,7 @@ won't take effect until you reboot the system.
 
     let current_active_units = get_active_units(&systemd)?;
 
-    let template_unit_re = Regex::new(r"^(.*)@[^\.]*\.(.*)$")
+    let template_unit_re = Regex::new(r"^(.*)@.*\.(.*)$")
         .context("Invalid regex for matching systemd template units")?;
     let unit_name_re = Regex::new(r"^(.*)\.[[:lower:]]*$")
         .context("Invalid regex for matching systemd unit names")?;
