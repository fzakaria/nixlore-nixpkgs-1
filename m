From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Feature Request] tmux: Add ability to add own configureFlags
Date: Sun, 19 Nov 2023 11:01:54 +0000
Message-ID: <268472.c1817820348@nixpkgs.nixlore.dev>
In-Reply-To: <268472@nixpkgs.nixlore.dev>
References: <268472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268472#issuecomment-1817820348
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think upstream tmux doesn't have a sixel-including versioned release yet, though (3.3a is older than the branch merge).

Separately, maybe — _if_ once upstream `tmux` makes a release we don't enable sixel by default — the module should only allowing overriding the package (overriding configure flags for a package directly is straightforward enough). 

Actually with package override you'll have an option to override both `src` and `configureFlags`.

This gives a sixel-enabled `tmux`:
```
tmux.overrideAttrs (x: {
  configureFlags = (x.configureFlags or []) ++ 
    ["--enable-sixel"]; 
  src = fetchFromGitHub {
    owner = "tmux"; 
    repo="tmux"; 
    rev = "bdf8e614af34ba1eaa8243d3a818c8546cb21812"; 
    hash = "sha256-ZMlpSOmZTykJPR/eqeJ1wr1sCvgj6UwfAXdpavy4hvQ="; 
  }; 
  patches = []; 
})
```
