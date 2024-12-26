From: "DYnamoX513" <DYnamoX513@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim 0.10.3 on Darwin freezes
Date: Thu, 26 Dec 2024 03:46:15 +0000
Message-ID: <368247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368247
X-GitHub-Login: DYnamoX513
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Editing a cpp file using the same Neovim configuration:
1. nixpkgs-unstable.neovim-unwrapped freezes
2. Neovim installed by Homebrew works well
3. Neovim from the original repo works well

## Steps To Reproduce

1. `nix-shell -p neovim`
2. Create a new .cpp file with the following contents
```cpp

#include <cstdint>

///\brief Category token.
/// Do not change the enum value, as some old codes use </==/!=/> for comparison (needed_by_csc)
enum class Category : std::uint8_t {
    STOCK = 0,
};

```
3.  Deleting two `/` before "Do not change ... "
4.  Neovim stuck

## Additional context

No LSP enabled.

## Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.2.0, macOS 15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/73cnf2k7mji95fcflvay15pdw4skhhk5-source`

## Screen recording
The left pane is nvim and the right one is /opt/homebrew/bin/nvim

https://github.com/user-attachments/assets/c4723c4c-20e5-4a07-9120-8b8edab93806

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368247
