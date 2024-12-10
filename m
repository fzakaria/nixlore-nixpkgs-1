From: "Ben" <38633150+Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/README.md: pkg version need not be changed after patches
Date: Tue, 10 Dec 2024 15:46:30 +0000
Message-ID: <363964.patch.ffb14c811abb@nixpkgs.nixlore.dev>
In-Reply-To: <363964@nixpkgs.nixlore.dev>
References: <363964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363964/commits/ffb14c811abb15cb86c522e8bca9cc8491395034
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/README.md | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/README.md b/pkgs/README.md
index 49c31a76ed43..9c78f667c002 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -492,6 +492,11 @@ Examples going from bad to best practices:
 Sometimes, changes are needed to the source to allow building a derivation in nixpkgs, or to get earlier access to an upstream fix or improvement.
 When using the `patches` parameter to `mkDerivation`, make sure the patch name clearly describes the reason for the patch, or add a comment.
 
+> [!Note]
+> The version of the package does not need to be changed just because a patch is applied. Declarative package installations don't depend on the version, while imperative `nix-env` installations can use [`upgrade --eq/leq/--always`](https://nix.dev/manual/nix/2.25/command-ref/nix-env/upgrade#flags).
+>
+> See [Versioning](#versioning) for details on package versioning.
+
 ### Fetching patches
 
 In the interest of keeping our maintenance burden and the size of Nixpkgs to a minimum, patches already merged upstream or published elsewhere _should_ be retrieved using `fetchpatch`:
