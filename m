From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.buildFHSEnv.libtinfo: init
Date: Tue, 16 Jan 2024 08:22:42 +0000
Message-ID: <279844.c1893262199@nixpkgs.nixlore.dev>
In-Reply-To: <279844@nixpkgs.nixlore.dev>
References: <279844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279844#issuecomment-1893262199
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Mic92 for joining the discussion! Sorry for being slow to respond, only now I got into the computer where the proprietary software is located. Indeed the solution you propose is working for the shared object I initially encountered the issue with. I also managed to fix the test!

What do you think of creating packages like these:

```nix
  libtinfo = ncurses.override {
    unicodeSupport = false;
    termlibSupport = true;
  };
  libtinfo5 = ncurses5.override {
    unicodeSupport = false;
    termlibSupport = true;
  };
```

After also making the appropriate modifications to ncurses' expression?
