From: "Lewenhaupt" <Lewenhaupt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Vim sqlite-lua] Insert of sqlite binary is not a string
Date: Sun, 27 Oct 2024 21:27:18 +0000
Message-ID: <351754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351754
X-GitHub-Login: Lewenhaupt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sqlite-lua override is incorrect and doesn't work because the substitution does not place the path as a string in the file causing an error when loading the sqlite/defs.lua file. This is the line that I have in my store: `path = vim.g.sqlite_clib_path or /nix/store/g2i5j8i0bwfih7hg2wbc15k2969bckn3-sqlite-3.46.0/lib/libsqlite3.so`.
I think it's simply a missing wrap of the `${lib.escapeShellArg libsqlite}` value.
https://github.com/NixOS/nixpkgs/blob/86e78d3d2084ff87688da662cf78c2af085d8e73/pkgs/applications/editors/vim/plugins/overrides.nix#L2018
@khaneliman

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351754
