From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrapNeovimUnstable: configure plugins via lua code instead of vimL
Date: Wed, 30 Apr 2025 05:10:00 +0000
Message-ID: <402968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402968
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Status Quo

The `wrapNeovimUnstable` function creates a lua init file for neovim from the `luaRcContent` parameter since #222907. Inside the `plugins` parameter the function accepts a list of attrsets which may have a `config` key.  But these config snippets are used as vimL code and are written into an extra vimL init file which is then sourced from the lua init file.

# Feature Request

I would like to have the ability to add lua config code to the plugins list that is interpolated into the lua init file for neovim.

I am unsure if that should be a new key in the plugins attrsets like `luaConfig` or if the semantics for the old key should be changed.  We could also add another key `vimLConfig` and deprecate the old `config` key.

# CC

@teto, @NixOS/neovim

---
GitHub: https://github.com/NixOS/nixpkgs/issues/402968
