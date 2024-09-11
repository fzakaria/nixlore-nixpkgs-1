From: "ttrei" <ttrei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.avante-nvim: Init at 2024-09-15
Date: Wed, 11 Sep 2024 19:24:40 +0000
Message-ID: <339921.c2344532836@nixpkgs.nixlore.dev>
In-Reply-To: <339921@nixpkgs.nixlore.dev>
References: <339921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339921#issuecomment-2344532836
X-GitHub-Login: ttrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@caarlos0, please check if the libraries are present in nix store:
```
$ nvim --headless -c ':scriptnames' -c 'q!' 2>&1 | grep avante
 34: /nix/store/xr8j7a7y5r5skicnwbi9pqbi70zmgaap-vimplugin-avante.nvim-2024-09-08/plugin/avante.lua
$ ls -l /nix/store/xr8j7a7y5r5skicnwbi9pqbi70zmgaap-vimplugin-avante.nvim-2024-09-08/build
total 8.0K
lrwxrwxrwx 3 root root 90 Jan  1  1970 avante_templates.so -> /nix/store/yf7x6swkfz2pyl6lpf2kpig97dablz03-avante-nvim-lib-2024-09-08/avante_templates.so
lrwxrwxrwx 3 root root 91 Jan  1  1970 avante_tokenizers.so -> /nix/store/yf7x6swkfz2pyl6lpf2kpig97dablz03-avante-nvim-lib-2024-09-08/avante_tokenizers.so
```
