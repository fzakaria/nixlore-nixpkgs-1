From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/renovate: Add note about linting systemd scripts
Date: Sun, 12 Jan 2025 09:02:07 +0000
Message-ID: <373131.patch.9ec8ebf5ffbd@nixpkgs.nixlore.dev>
In-Reply-To: <373131@nixpkgs.nixlore.dev>
References: <373131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373131/commits/9ec8ebf5ffbd9d18a56ace1781092149159b2848
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/renovate.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/renovate.nix b/nixos/tests/renovate.nix
index 4bfdab4edec3..52bcc867173c 100644
--- a/nixos/tests/renovate.nix
+++ b/nixos/tests/renovate.nix
@@ -31,6 +31,8 @@ import ./make-test-python.nix (
           enable = true;
           settings.server.HTTP_PORT = 3000;
         };
+        # Uncomment the next line to lint service scripts (Note: breaks VM startup; see #373166)
+        #systemd.enableStrictShellChecks = true;
       };
 
     testScript = ''
