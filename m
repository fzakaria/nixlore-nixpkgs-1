From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: azure-cli-extensions: refactor update script of auto-generated extensions
Date: Mon, 16 Sep 2024 05:53:31 +0000
Message-ID: <342214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342214
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There are some shortcomings of the current implementation:

- No SRI-hashes used (https://github.com/NixOS/nixpkgs/pull/341924#issuecomment-2351550017)
- Commit script is really hacky, manual work still needed for correct commits
- No auto-update (update bot) for single extensions
- No auto-update for extensions packaged manually

### Plan for a refactoring

- Rewrite update script in Python (very sad to see my 100 line jq script go :smiling_face_with_tear:)
- Implement SRI-Hash support
- Store generated extensions as JSON: This will allow us easy updates of single packages as we can identify and access single elements of the set

In theory, we don't need the commit script anymore when the updates via update-bot work as expected. On the other hand it would still be nice to update the extensions when updating the CLI.


### State of implementation

- [x] Basic python rewrite that can update the generated extension set
- [x] Replace commit script with native python
- [x] Command to use as update script for individual extensions
- [ ] Command to print things needed for manually packaging a new extension
- [ ] Update the README

---

@nbraud offered to do an initial implementation

cc @ulrikstrid as co-maintainer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342214
