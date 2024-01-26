From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dopewars: init at 1.6.2
Date: Fri, 26 Jan 2024 17:58:24 +0000
Message-ID: <281805.c1912462008@nixpkgs.nixlore.dev>
In-Reply-To: <281805@nixpkgs.nixlore.dev>
References: <281805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281805#issuecomment-1912462008
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was going to patch the source code to look for the scoreboard file in ~/.local/share but that turned out to be too much of a hassle since the game was looking in a potentially non-existent directory. I ended up using `makeWrapper` and got it working that way by running mkdir before the game starts.

Add `scoreDirectory ? "$HOME/.local/share"` and `makeWrapper` to the expression's arguments at the top and add this post install phase:
```nix
  postInstall = ''
    wrapProgram $out/bin/dopewars \
      --run 'mkdir -p ${scoreDirectory}' \
      --add-flags '-f ${scoreDirectory}/dopewars.sco'
  '';
```
