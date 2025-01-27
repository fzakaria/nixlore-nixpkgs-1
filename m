From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux/common-config: update memory hotplug Kconfig options
Date: Mon, 27 Jan 2025 07:54:37 +0000
Message-ID: <377235.patch.a2a0ee76bb4b@nixpkgs.nixlore.dev>
In-Reply-To: <377235@nixpkgs.nixlore.dev>
References: <377235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377235/commits/a2a0ee76bb4b260b43a795a626c9c5cf03ca89b1
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following upstream changes[0], replacing the single Kconfig option
MEMORY_HOTPLUG_DEFAULT_ONLINE with four new granular options for finer
control over memory hotplug behavior. The new Kconfig option
MHP_DEFAULT_ONLINE_TYPE_ONLINE_AUTO maintains "backward compatibility"
with the previous behavior.

This aligns nixpkgs with the upstream changes.

[0]: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/mm/Kconfig?id=44d46b76c3a4b514a0cc9dab147ed430e5c1d699
---
 pkgs/os-specific/linux/kernel/common-config.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 4c9e256a8dcb..ffdf8883641e 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1342,7 +1342,8 @@ let
             ACPI_HOTPLUG_CPU = yes;
             ACPI_HOTPLUG_MEMORY = yes;
             MEMORY_HOTPLUG = yes;
-            MEMORY_HOTPLUG_DEFAULT_ONLINE = yes;
+            MEMORY_HOTPLUG_DEFAULT_ONLINE = whenBetween "4.6" "6.14" yes;
+            MHP_DEFAULT_ONLINE_TYPE_ONLINE_AUTO = whenAtLeast "6.14" yes;
             MEMORY_HOTREMOVE = yes;
             HOTPLUG_CPU = yes;
             MIGRATION = yes;
