From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mercurial: don't allowGitDependencies
Date: Fri, 07 Feb 2025 18:53:07 +0000
Message-ID: <380171.patch.19ed2a43610e@nixpkgs.nixlore.dev>
In-Reply-To: <380171@nixpkgs.nixlore.dev>
References: <380171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380171/commits/19ed2a43610ebe15e256863d4855bf93dbbe67b4
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without allowGitDependencies set to false, there is a dependency chain
fetchCargoVendor -> nix-prefetch-git -> nix. Since Lix requires Mercurial for
its tests, this would cause infinite recursion when the nix package was
overlaid with Lix. Since Mercurial does not have Git dependencies, simply
disallow them.
---
 pkgs/applications/version-management/mercurial/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/mercurial/default.nix b/pkgs/applications/version-management/mercurial/default.nix
index 8806d8bec6d4..b01036d2292e 100644
--- a/pkgs/applications/version-management/mercurial/default.nix
+++ b/pkgs/applications/version-management/mercurial/default.nix
@@ -55,6 +55,7 @@ let
         rustPlatform.fetchCargoVendor {
           inherit src;
           name = "mercurial-${version}";
+          allowGitDependencies = false;
           hash = "sha256-k/K1BupCqnlB++2T7hJxu82yID0jG8HwLNmb2eyx29o=";
           sourceRoot = "mercurial-${version}/rust";
         }
