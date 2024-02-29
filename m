From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/kde: set meta.platforms
Date: Thu, 29 Feb 2024 08:30:15 +0000
Message-ID: <292288.patch.da0b0fdedd24@nixpkgs.nixlore.dev>
In-Reply-To: <292288@nixpkgs.nixlore.dev>
References: <292288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292288/commits/da0b0fdedd24dd0c65ff8ef3780b0ec3b0c38290
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/lib/mk-kde-derivation.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/kde/lib/mk-kde-derivation.nix b/pkgs/kde/lib/mk-kde-derivation.nix
index 714a81ce4420..ddada8fb77f0 100644
--- a/pkgs/kde/lib/mk-kde-derivation.nix
+++ b/pkgs/kde/lib/mk-kde-derivation.nix
@@ -108,6 +108,9 @@ in
           homepage = "https://invent.kde.org/${projectInfo.${pname}.repo_path}";
           license = lib.filter (l: l != null) (map (l: licensesBySpdxId.${l}) licenseInfo.${pname});
           maintainers = lib.teams.qt-kde.members;
+          # Platforms are currently limited to what upstream tests in CI, but can be extended if
+          # there's interest.
+          platforms = lib.platforms.linux ++ lib.platforms.freebsd;
         }
         // meta;
     };
