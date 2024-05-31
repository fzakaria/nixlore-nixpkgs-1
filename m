From: "oliveirarleo" <oliveirarleo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zed Editor package can't use language servers
Date: Fri, 31 May 2024 11:56:53 +0000
Message-ID: <309662.c2141896247@nixpkgs.nixlore.dev>
In-Reply-To: <309662@nixpkgs.nixlore.dev>
References: <309662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309662#issuecomment-2141896247
X-GitHub-Login: oliveirarleo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try this:
In my `configuration.nix`:
```nix
 with pkgs; [
  unstable-small.zed-editor
  nodePackages.typescript-language-server
  tree-sitter-grammars.tree-sitter-javascript
  elixir-ls
  tree-sitter-grammars.tree-sitter-elixir
 ...
]
```

Run with:
```sh
steam-run zed &
```
I got it working by running with `steam-run`, since the default download fails and binaries for the lsp are not patched. The editor uses the system's lsp in case it cannot download.

I've noticed this by investigating zed logs and seeing logs of the downloaded `node` command was not patched. Seems like there is more to it, since elixir was not working without steam run as well.
![image](https://github.com/NixOS/nixpkgs/assets/11539269/7ea1e057-3e6f-494f-8ae7-4823b0213a9d)
