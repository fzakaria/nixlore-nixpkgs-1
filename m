From: "Hannes" <h@nnes.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: Update VSCode extension docs to suggest creating a folder for each extension
Date: Mon, 16 Jun 2025 01:46:33 +0000
Message-ID: <417117.patch.eb29fffa5c3d@nixpkgs.nixlore.dev>
In-Reply-To: <417117@nixpkgs.nixlore.dev>
References: <417117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417117/commits/eb29fffa5c3d35f7b92a73ab326ff811610d2426
X-GitHub-Login: Hasnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/README.md | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/README.md b/pkgs/applications/editors/vscode/extensions/README.md
index 09de650067fc..3977dc5a3e13 100644
--- a/pkgs/applications/editors/vscode/extensions/README.md
+++ b/pkgs/applications/editors/vscode/extensions/README.md
@@ -2,10 +2,10 @@
 
 ## Conventions for adding new extensions
 
-* Extensions are named in the **lowercase** version of the extension's unique identifier. Which is found on the marketplace extension page, and is the name under which the extension is installed by VSCode under `~/.vscode`.
+* Extensions are named in the **lowercase** version of the extension's unique identifier which is found on the extension's marketplace page, and is the name under which the extension is installed by VSCode under `~/.vscode`.
   Extension location should be: ${lib.strings.toLower mktplcRef.publisher}.${lib.string.toLower mktplcRef.name}
 
-* Move extension to a discrete directory whenever the extension needs extra parameters/packages (at top of the file) or other files (such as patches, update script, components). Global index file parameters/packages should be utilities shared by many extensions. Extension specific parameters/packages should not be in the global index page.
+* When adding a new extension, place its definition in a `default.nix` file in a directory with the extension's ID (e.g. `publisher.extension-name/default.nix`) and refer to it in `./default.nix`, e.g. `publisher.extension-name = callPackage ./publisher.extension-name { };`.
 
 * Currently `nixfmt-rfc-style` formatter is being used to format the VSCode extensions.
 
@@ -39,4 +39,4 @@
       > vscode-extensions.publisher.extension-name: 1.2.3 -> 2.3.4
       >
       > Release: https://github.com/owner/project/releases/tag/2.3.4
-  - Multiple extensions can be added in a single PR, but each extension requires it's own commit.
+  - Multiple extensions can be added in a single PR, but each extension requires its own commit.
