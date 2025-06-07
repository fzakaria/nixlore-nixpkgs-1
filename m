From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aliases: make aliases supported for 2 years/4 releases
Date: Sat, 07 Jun 2025 06:00:25 +0000
Message-ID: <414656.patch.30588d2e6300@nixpkgs.nixlore.dev>
In-Reply-To: <414656@nixpkgs.nixlore.dev>
References: <414656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414656/commits/30588d2e6300ec17835e317c49efdc994515ab93
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e34f83d9ce72..ffc9929d8eaa 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -10,6 +10,11 @@ lib: self: super:
 
 # A script to convert old aliases to throws and remove old
 # throws can be found in './maintainers/scripts/remove-old-aliases.py'.
+# We aim to run it after each nixos release branchoff. Feel free to
+# convert aliases 2-years older than the next nixos release to throws:
+#     major=$(nix eval --impure --expr 'with import ./lib; versions.major version' --raw)
+#     minor=$(nix eval --impure --expr 'with import ./lib; versions.minor version' --raw)
+#     echo ./maintainers/scripts/remove-old-aliases.py --year $(("20$major" - 2)) --month "$minor" --file ./pkgs/top-level/aliases.nix
 
 # Add 'preserve, reason: reason why' after the date if the alias should not be removed.
 # Try to keep them to a minimum.
