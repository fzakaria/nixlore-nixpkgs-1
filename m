From: "Quentin Aristote" <62126931+qaristote@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] doc: minimal profile: explain building the configurations may be costly
Date: Tue, 11 Jun 2024 19:40:39 +0000
Message-ID: <319122.patch.ee0b90a6974b@nixpkgs.nixlore.dev>
In-Reply-To: <319122@nixpkgs.nixlore.dev>
References: <319122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319122/commits/ee0b90a6974bcbea60948f375e2892925395d3b8
X-GitHub-Login: qaristote
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/NixOS/nixpkgs/issues/319102
---
 nixos/doc/manual/configuration/profiles/minimal.section.md | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/doc/manual/configuration/profiles/minimal.section.md b/nixos/doc/manual/configuration/profiles/minimal.section.md
index 02a3b65ae422..438d4daa98cc 100644
--- a/nixos/doc/manual/configuration/profiles/minimal.section.md
+++ b/nixos/doc/manual/configuration/profiles/minimal.section.md
@@ -7,3 +7,10 @@ graphical stuff. It's a very short file that enables
 only support the user-selected locale,
 [disables packages' documentation](#opt-documentation.enable),
 and [disables sound](#opt-sound.enable).
+
+With this profile enabled, a lot of package derivations will differ from the
+ones available for download in the binary cache (because they are built with
+X libraries enabled by default), and will thus have to be built locally. 
+Hence, while configurations built using this profile may be appropriate for
+machines with low resources, the configurations themselves should still be
+built on more powerful machines.
