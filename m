From: "MithicSpirit" <rpc01234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] autotrash: add to python-aliases
Date: Mon, 23 Sep 2024 02:44:07 +0000
Message-ID: <343855.patch.5da1088fcec3@nixpkgs.nixlore.dev>
In-Reply-To: <343855@nixpkgs.nixlore.dev>
References: <343855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343855/commits/5da1088fcec3cac9ccd84062ae36147a1487500f
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was moved out of python packages last commit, but this preserves
backwards compatibility.
---
 pkgs/top-level/python-aliases.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 73ca96638605..683090c48c68 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -60,6 +60,7 @@ mapAliases ({
   asyncio-mqtt = throw "asyncio-mqtt has been replaced by aiomqtt, which is not API compatible."; # added 2024-07-07
   asyncio-nats-client = nats-py; # added 2022-02-08
   atsim_potentials = atsim-potentials; # added 2023-10-08
+  inherit (super.pkgs) autotrash; # added 2024-09-23
   awkward0 = throw "awkward0 has been removed, use awkward instead"; # added 2022-12-13
   Babel = babel; # added 2022-05-06
   backports_csv = throw "backports_csv has been removed, since we no longer need to backport to python2"; # added 2023-07-28
