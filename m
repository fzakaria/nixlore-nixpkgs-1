From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Thu, 22 May 2025 01:57:39 +0000
Message-ID: <408414.c2899682783@nixpkgs.nixlore.dev>
In-Reply-To: <408414@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#issuecomment-2899682783
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some thoughts on approaches to supporting multiple grammars for the same language without introducing extra boilerplate for the majority:

1. An optional `attrName` attribute that overrides the default for if/when a situation may be encountered with multiple good grammars:

```nix
# grammar-sources.nix
[
  {
    language = "indentlang";
    attrName = "indentlang-spaces";
    version = "0.1.0";
    url = "github:indentlang/tree-sitter-indentlang";
    hash = "";
  }
  {
    language = "indentlang";
    attrName = "indentlang-tabs";
    version = "1.2.3";
    url = "github:tabs4life/tree-sitter-indentlang";
    hash = "";
  }
]
```

2. Inferring a default for `language` from the containing attr name:

```nix
# grammar-sources.nix
{
  nix = {
    # language = "nix" will be inferred here
    # ...
  };

  indentlang-spaces = {
    language = "indentlang";
    # ...
  };

  indentlang-tabs = {
    language = "indentlang";
    # ...
  };
}
```
