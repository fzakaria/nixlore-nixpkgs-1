From: "Bradley Cooley" <bradley.cooley@xiantinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions-docs: new packages should be in own directory
Date: Tue, 11 Feb 2025 17:07:39 +0000
Message-ID: <381228.patch.02fa7b134b3d@nixpkgs.nixlore.dev>
In-Reply-To: <381228@nixpkgs.nixlore.dev>
References: <381228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381228/commits/02fa7b134b3d1655d5749eb8aec3ea5b58b06ba0
X-GitHub-Login: Bradley-Cooley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/README.md b/pkgs/applications/editors/vscode/extensions/README.md
index 09de650067fc..646de4e2ff1a 100644
--- a/pkgs/applications/editors/vscode/extensions/README.md
+++ b/pkgs/applications/editors/vscode/extensions/README.md
@@ -5,7 +5,7 @@
 * Extensions are named in the **lowercase** version of the extension's unique identifier. Which is found on the marketplace extension page, and is the name under which the extension is installed by VSCode under `~/.vscode`.
   Extension location should be: ${lib.strings.toLower mktplcRef.publisher}.${lib.string.toLower mktplcRef.name}
 
-* Move extension to a discrete directory whenever the extension needs extra parameters/packages (at top of the file) or other files (such as patches, update script, components). Global index file parameters/packages should be utilities shared by many extensions. Extension specific parameters/packages should not be in the global index page.
+* By default, extensions should be added in a discrete directory with the directory named according to the above convention. Most extension directories will contain a single `default.nix` file, but some may contain additional files for patches, update scripts, or other components. With the new default.nix file inside a directory, the global index file should be updated to include a `callPackage`.
 
 * Currently `nixfmt-rfc-style` formatter is being used to format the VSCode extensions.
 
