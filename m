From: "tirr-c" <tirr-c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: `withNodeJs` regressed
Date: Sat, 19 Oct 2024 16:00:11 +0000
Message-ID: <349496.c2424014629@nixpkgs.nixlore.dev>
In-Reply-To: <349496@nixpkgs.nixlore.dev>
References: <349496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349496#issuecomment-2424014629
X-GitHub-Login: tirr-c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[coc.nvim] is not a Node.js plugin itself, but depends on `node` binary present in `PATH`. I guess coc.nvim is popular enough that users notice the breakage and think `withNodeJs` regressed.

coc.nvim will use Node.js binary set in `g:coc_node_path` or `COC_NODE_PATH` env variable before searching in `PATH` ([source]). I worked around the issue by adding the variable to the wrapper:
```nix
[ "--set" "COC_NODE_PATH" (lib.getExe nodejs) ]
```

[coc.nvim]: https://github.com/neoclide/coc.nvim
[source]: https://github.com/neoclide/coc.nvim/blob/9fd857818977ce9f9f6f7271034fc917dede7035/plugin/coc.vim#L629
