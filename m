From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/spiped: use systemctl restart during activation
Date: Wed, 23 Oct 2024 12:26:32 +0000
Message-ID: <350705.patch.7b8430701af7@nixpkgs.nixlore.dev>
In-Reply-To: <350705@nixpkgs.nixlore.dev>
References: <350705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350705/commits/7b8430701af74d9063df02cd1c07d17214daefdf
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As is common with other networking services, stopIfChanged=true (the default) can cause O(seconds) downtime during activation.

Reduce this downtime by disabling stopIfChanged as done in:
* sshd https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/ssh/sshd.nix#L569
* tailscale https://github.com/NixOS/nixpkgs/pull/170210
---
 nixos/modules/services/networking/spiped.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/spiped.nix b/nixos/modules/services/networking/spiped.nix
index a5188d933995..09d8156d1c51 100644
--- a/nixos/modules/services/networking/spiped.nix
+++ b/nixos/modules/services/networking/spiped.nix
@@ -186,6 +186,7 @@ in
         Restart   = "always";
         User      = "spiped";
       };
+      stopIfChanged = false;
 
       scriptArgs = "%i";
       script = "exec ${pkgs.spiped}/bin/spiped -F `cat /etc/spiped/$1.spec`";
