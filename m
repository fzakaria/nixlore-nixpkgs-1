From: "Bradley-Cooley" <Bradley-Cooley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-extensions: migrate extensions to their own subdirectory instead of global index
Date: Tue, 11 Feb 2025 17:20:46 +0000
Message-ID: <381230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381230
X-GitHub-Login: Bradley-Cooley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there! It seems that right now, most vscode-extensions exist in pkgs/applications/editors/vscode/extensions/default.nix. When they are in this file, those extensions apparently do not get picked up by rryan-tm for updates. It seems like the preferred default would be to have auto updates. I created a PR addressing this: #381228 .

Assuming there is agreement that this should be the default for new packages, would there also be interest in moving packages currently in the global index into their own directories in order to support them with auto-updates?

I'd imagine this as a single large refactoring on a staging branch targeting all extensions in pkgs/applications/editors/vscode/extensions/default.nix that do not have a maintainer listed and are built in the global index rather than via callPackage. Additionally, reaching out to all maintainers of extensions where maintainers are listed to ask if they would like their maintained extensions added to the refactor to be marked by the update bot.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/381230
