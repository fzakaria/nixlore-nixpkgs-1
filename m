From: "jjpe" <jjpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashes when opened
Date: Fri, 22 Dec 2023 00:57:52 +0000
Message-ID: <275384.c1867099912@nixpkgs.nixlore.dev>
In-Reply-To: <275384@nixpkgs.nixlore.dev>
References: <275384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275384#issuecomment-1867099912
X-GitHub-Login: jjpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can confirm that the solution mentioned by @huantianad seems to temporarily resolve the issue. (Thanks! 😊)
> 
> ```nix
> nix run --impure nixpkgs/452b8162ecc995793d906cde424b652fa3dd1314#steam
> ```

This doesn't quite work on my box, but the modified form
```nix
export NIXPKGS_ALLOW_UNFREE=1;  nix  --extra-experimental-features nix-command  --extra-experimental-features flakes  run --impure nixpkgs/452b8162ecc995793d906cde424b652fa3dd1314#steam
```
does work for me :slightly_smiling_face:
