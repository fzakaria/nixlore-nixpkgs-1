From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python310Packages.debugpy
Date: Sun, 10 Mar 2024 21:10:07 +0000
Message-ID: <285393.c1987363602@nixpkgs.nixlore.dev>
In-Reply-To: <285393@nixpkgs.nixlore.dev>
References: <285393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285393#issuecomment-1987363602
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I can reproduce this with
```sh
nix build --rebuild --no-link --print-out-paths \
    "github:NixOS/nixpkgs/9df3e30ce24fd28c7b3e2de0d986769db5d6225d#python311Packages.debugpy"
```

Here are the full [build logs](https://gist.github.com/RuRo/204cbb5756594c7932d56af6565db1b4).

Can we reopen this issue, or should I open a new one?

Edit: The above command no longer reproduces the timeouts for me, so it seems that the tests are flaky or there is some race condition involved. :disappointed:
