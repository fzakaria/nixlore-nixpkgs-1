From: "lyynd" <lyynd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: fix silent option... again
Date: Tue, 06 May 2025 12:49:26 +0000
Message-ID: <402399.c2854453578@nixpkgs.nixlore.dev>
In-Reply-To: <402399@nixpkgs.nixlore.dev>
References: <402399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402399#issuecomment-2854453578
X-GitHub-Login: lyynd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant I tried and you are right, the problem is that we use `symlinkJoin`. If we do it like this:
```
finalPackage = cfg.package.overrideAttrs (old : {
  postBuild = (old.postBuild or "") + ''
    wrapProgram "$out/bin/direnv" \
      --set-default 'DIRENV_CONFIG' '/etc/direnv'
    rm -rf "$out/share/fish"
  '';
});
```
Then it correctly uses the final build path in `direnv hook`.
