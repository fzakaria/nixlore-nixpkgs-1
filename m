From: "c4710n" <c4710n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammar: ensure enough space when updating id of shared lib on Darwin
Date: Mon, 04 Dec 2023 06:30:18 +0000
Message-ID: <271974.c1837921318@nixpkgs.nixlore.dev>
In-Reply-To: <271974@nixpkgs.nixlore.dev>
References: <271974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271974#issuecomment-1837921318
X-GitHub-Login: c4710n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, @a-n-n-a-l-e-e  Thanks for your guidance.

I have:
+ moved the change to `env` variables
+ changed the target to `staging` branch

And, I changed the title of PR and commit message to more descriptive ones.

---

> how do i build this on darwin to reproduce this error?

This error won't occur if we use the output directly. But when we want to further process the output, the error will occur. For example, let's build `tree-sitter-clojure`:

```
$ nix build .#legacyPackages.x86_64-darwin.tree-sitter-grammars.tree-sitter-clojure

# create a lab
$ mkdir lab && cd lab

$ cp ../result/parser  ./parser

# changes identification name of the dynamic shared library to a very long name
$ install_name_tool \
  -id /nix/store/dwh6vsxb1mr2rjzmr11hn51ih76ilxdj-tree-sitter-grammars/lib/libtree-sitter-clojure.dylib \
  ./parser
error: install_name_tool: changing install names or rpaths can't be redone for: ./parser (for architecture x86_64) because larger updated load commands do not fit (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)
```

In short, tree-sitter-grammar isn't broken, but it doesn't support changing the identification name of a dynamic shared library to a very long name, which is necessary in my case. This PR is trying to add this kind of support, without effecting others.
