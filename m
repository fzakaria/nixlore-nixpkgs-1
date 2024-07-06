From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish-lsp: init at 1.0.7
Date: Sat, 06 Jul 2024 11:52:06 +0000
Message-ID: <320463.c2211747801@nixpkgs.nixlore.dev>
In-Reply-To: <320463@nixpkgs.nixlore.dev>
References: <320463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320463#issuecomment-2211747801
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I just discovered `fish-lsp` and tried the current nix expression proposed in this PR.
I noticed that there's an error (which doesn't happen with fish-lsp installed with yarn directly), when using neovim
```
Error executing vim.schedule lua callback: ...wrapped-0.10.0/share/nvim/runtime/lua/vim/lsp/client.lua:589: RPC
[Error] code_name = InternalError, message = "Request initialize failed with message: EACCES: permission denied
, open '/nix/store/jrfy0p7carxkb9kc2rpjzvyb5zl7b9dz-fish-lsp-1.0.7/libexec/fish-lsp/deps/fish-lsp/logs.txt'"
stack traceback:
        [C]: in function 'assert'
        ...wrapped-0.10.0/share/nvim/runtime/lua/vim/lsp/client.lua:589: in function ''
        vim/_editor.lua: in function <vim/_editor.lua:0>
Error executing vim.schedule lua callback: ...wrapped-0.10.0/share/nvim/runtime/lua/vim/lsp/client.lua:589: RPC
```
I haven't looked into the details, but it seems like `fish-lsp` is trying to write to the `logs.txt` which is in the nix store.

Thanks for the effort and time put into this, have a nice day :)
