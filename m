From: "petertriho" <petertriho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish-lsp: init at 1.0.7
Date: Sun, 07 Jul 2024 07:43:00 +0000
Message-ID: <320463.c2212357106@nixpkgs.nixlore.dev>
In-Reply-To: <320463@nixpkgs.nixlore.dev>
References: <320463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320463#issuecomment-2212357106
X-GitHub-Login: petertriho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leana8959 I couldn't get it to work with `makeWrapper` but works with `wrapProgram`

```
...
    nativeBuildInputs = with pkgs; [
      makeWrapper
      ...
    ];
...
    postInstall = ''
      wrapProgram "$out/bin/fish-lsp" \
        --set-default fish_lsp_logfile "/tmp/fish_lsp_logs.txt"
    '';
```

Was still getting errors with `--set-default fish_lsp_disabled_handlers logging` and `--set-default fish_lsp_disabled_handlers "logging"`

@gungun974 it might be worth using `--set-default`, it's a bit opinionated but probably worth it
