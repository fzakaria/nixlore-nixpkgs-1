From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] systemd v255
Date: Mon, 29 Jan 2024 01:51:00 +0000
Message-ID: <268521.c1913829088@nixpkgs.nixlore.dev>
In-Reply-To: <268521@nixpkgs.nixlore.dev>
References: <268521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268521#issuecomment-1913829088
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a patch I've applied to test it: 
```
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 87333999313e..cc60f99bf1e8 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -115,6 +115,8 @@ let
       # Reboot stuff.
       "reboot.target"
       "systemd-reboot.service"
+      "soft-reboot.target"
+      "systemd-soft-reboot.service"
       "poweroff.target"
       "systemd-poweroff.service"
       "halt.target"
```
