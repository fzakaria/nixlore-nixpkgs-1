From: "kiike" <kiike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basedpyright: init at 1.12.3
Date: Thu, 02 May 2024 11:32:42 +0000
Message-ID: <308503.c2090274798@nixpkgs.nixlore.dev>
In-Reply-To: <308503@nixpkgs.nixlore.dev>
References: <308503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308503#issuecomment-2090274798
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test:
1. I have started a nix-shell with `nix shell .#basedpyright`
2. included the basedpyright helix config in my home-manager config:

```
programs.helix.languages."language-server" = {
  basedpyright = {
    command = "basedpyright-langserver";
    args = [ "--stdio" ];
    config = { };
    };
};
```

3. Included the config in a Python project:
```
cat .helix/languages.toml
[[language]]
name = "python"
language-servers = ["basedpyright"]
```

4. Tested whether the configuration is fine:
```
hx --health python
Configured language servers:
  ✓ basedpyright-langserver: /nix/store/zrlvsrsflb7d8yxww42fgs4g12vcr47n-basedpyright-1.11.0/bin/basedpyright-langserver
Configured debug adapter: python3
Binary for debug adapter: /nix/store/3v2ch16fkl50i85n05h5ckss8pxx6836-python3-3.11.8/bin/python3
Configured formatter: None
Highlight queries: ✓
Textobject queries: ✓
Indent queries: ✓
```

![image](https://github.com/NixOS/nixpkgs/assets/464625/bc78940e-8bb2-4ffd-9fed-e7d7b31fda29)
