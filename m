From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.xmake-nvim: init at 2025-04-01
Date: Sat, 26 Apr 2025 20:54:47 +0000
Message-ID: <402127.c2832610150@nixpkgs.nixlore.dev>
In-Reply-To: <402127@nixpkgs.nixlore.dev>
References: <402127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402127#issuecomment-2832610150
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add 
```nix
xmake-nvim = super.xmake-nvim.overrideAttrs {
  nvimSkipModule = [
    # attempt to index upvalue 'options' (a nil value)
    "xmake.action"
    "xmake.command"
    "xmake.runner_wrapper"
  ];
};
```
to `overrides.nix`
