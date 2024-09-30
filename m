From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/logrotate: allow sending signal to arbitrary processes
Date: Mon, 30 Sep 2024 11:25:31 +0000
Message-ID: <345487.patch.4ca03e3a11a5@nixpkgs.nixlore.dev>
In-Reply-To: <345487@nixpkgs.nixlore.dev>
References: <345487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345487/commits/4ca03e3a11a5348d8057750aafa62e76ab1bd568
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Various postrotate scripts send e.g. SIGHUP to processes, to have them
reload their config or reopen their logfile.
---
 nixos/modules/services/logging/logrotate.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
index 412a19eadd11..1c161e167be8 100644
--- a/nixos/modules/services/logging/logrotate.nix
+++ b/nixos/modules/services/logging/logrotate.nix
@@ -261,6 +261,7 @@ in
         CapabilityBoundingSet = [
           "CAP_CHOWN"
           "CAP_DAC_OVERRIDE"
+          "CAP_KILL"
           "CAP_SETUID"
           "CAP_SETGID"
         ];
