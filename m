From: "lyynd" <lyynd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: fix silent option... again
Date: Tue, 06 May 2025 22:08:14 +0000
Message-ID: <402399.c2856227897@nixpkgs.nixlore.dev>
In-Reply-To: <402399@nixpkgs.nixlore.dev>
References: <402399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402399#issuecomment-2856227897
X-GitHub-Login: lyynd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange. I did this inside `nixos-rebuild repl`:
```
:b pkgs.direnv.overrideAttrs (old : {
  postBuild = (old.postBuild or "") + ''
    wrapProgram "$out/bin/direnv" \
      --set-default 'DIRENV_CONFIG' '/etc/direnv'
    rm -rf "$out/share/fish"
  '';
})
```
The resulting package has the correct direnv in `direnv hook fish` (itself) and `direnv status` shows that `DIRENV_CONFIG` is set correctly.
