From: "ZanovelloAlberto" <ZanovelloAlberto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tree-sitter-grammars
Date: Sun, 18 Aug 2024 17:52:45 +0000
Message-ID: <335624.c2295340653@nixpkgs.nixlore.dev>
In-Reply-To: <335624@nixpkgs.nixlore.dev>
References: <335624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335624#issuecomment-2295340653
X-GitHub-Login: ZanovelloAlberto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i found out i can use this in my mkDrivation 

```
  GRAMM=(pkgs.tree-sitter.withPlugins (p: [ p.tree-sitter-c p.tree-sitter-java p.tree-sitter-dot  ]));
```


```
ls -l $GRAMM 
total 16
lrwxrwxrwx 4 root root 79 Jan  1  1970 c.so -> /nix/store/mmqfbhxi7q55lf1rwq5smzabagv61kb1-tree-sitter-c-grammar-0.22.5/parser
lrwxrwxrwx 3 root root 81 Jan  1  1970 dot.so -> /nix/store/ivhc8lxh7kqn611ybxnm8c026dibm4di-tree-sitter-dot-grammar-0.22.5/parser
lrwxrwxrwx 4 root root 82 Jan  1  1970 java.so -> /nix/store/23hbs2q33601651fsb6p7a280dc73jlz-tree-sitter-java-grammar-0.22.5/parser
lrwxrwxrwx 2 root root 82 Jan  1  1970 json.so -> /nix/store/yqwjhzkzj072i5yysw6403lvjv0bqrm9-tree-sitter-json-grammar-0.22.5/parser
```
