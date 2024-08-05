From: "Erik Skytthe" <ers@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add docker devicemapper deprecation note to 24.05 release notes
Date: Mon, 05 Aug 2024 13:07:48 +0000
Message-ID: <332478.patch.45d91c84c7a3@nixpkgs.nixlore.dev>
In-Reply-To: <332478@nixpkgs.nixlore.dev>
References: <332478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332478/commits/45d91c84c7a35f3827310760dc12fe1b66171071
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2405.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 3bb993ec33c6..c0d6997ad7ab 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -286,6 +286,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
 
 - `davfs2`'s `services.davfs2.extraConfig` setting has been deprecated and converted to the free-form type option named `services.davfs2.settings` according to RFC42.
 
+- `docker` from ver. 25.x the device mapper driver has been deprecated and removed - https://docs.docker.com/storage/storagedriver/device-mapper-driver/ Therefore the `devicemapper` option have been removed from `virtualisation.docker.storageDriver`. Warning: changing the storage driver will cause any existing containers and images to become inaccessible.
+
 - `dwarf-fortress` has been updated to version 50, which is identical to the version on Steam, but without the paid elements like tilepacks.
   dfhack and Dwarf Therapist still work, and older versions are still packaged in case you'd like to roll back. Note that DF 50 saves will not be compatible with DF 0.47 and earlier.
   See [Bay 12 Games](http://www.bay12games.com/dwarves/) for more details on what's new in Dwarf Fortress.
