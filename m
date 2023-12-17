From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/munge: restart "on-failure" (the default was "no")
Date: Sun, 17 Dec 2023 22:24:23 +0000
Message-ID: <275080.patch.b27c3e8252a3@nixpkgs.nixlore.dev>
In-Reply-To: <275080@nixpkgs.nixlore.dev>
References: <275080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275080/commits/b27c3e8252a3890224a168af167ecebc56298d5f
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/munge.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/security/munge.nix b/nixos/modules/services/security/munge.nix
index 521f847802f6..9d306c205f94 100644
--- a/nixos/modules/services/security/munge.nix
+++ b/nixos/modules/services/security/munge.nix
@@ -63,6 +63,7 @@ in
         Group = "munge";
         StateDirectory = "munge";
         StateDirectoryMode = "0711";
+        Restart = "on-failure";
         RuntimeDirectory = "munge";
       };
 
