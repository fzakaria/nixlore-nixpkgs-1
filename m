From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ntopng
Date: Mon, 10 Feb 2025 17:47:56 +0000
Message-ID: <380866.c2648799336@nixpkgs.nixlore.dev>
In-Reply-To: <380866@nixpkgs.nixlore.dev>
References: <380866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380866#issuecomment-2648799336
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nDPI upstream changes that breaks it introduced here: https://github.com/ntop/nDPI/commit/53a6bae365618f9b301cf51e5f3f9d5450b0e280, after their 4.11 release.

ntopng fixed the break on the same day: https://github.com/ntop/ntopng/commit/7036134bdb4187490403779079f26d72680e45ef, after 6.2 release, no new version released yet.

Development seems to be following nDPI bleeding edge, it's pretty hard to find a commit that compiles with 4.12, going latest https://github.com/ntop/ntopng/commit/fc711ab8702650bb2d44c06f618ebf68020941e1 failed because [API changed](https://github.com/ntop/ntopng/commit/5d0a86bba3478879f3211bf373fbe79b6952a4e2). Found [a hint](https://github.com/ntop/ntopng/issues/8897) that lead to this commit: https://github.com/ntop/ntopng/commit/995888839d09242dce99a65a8979e536ac02eb18. Tested compile, it went fine.

```nix
final: prev: {
  ntopng = prev.ntopng.overrideAttrs (old: {
    version = "git+99588883";
    src = prev.fetchFromGitHub {
      owner = "ntop";
      repo = "ntopng";
      rev = "995888839d09242dce99a65a8979e536ac02eb18";
      hash = "sha256-HE/sLpHED1cOqD8Pc1Ui8fwh2Yc68nRJYfyBOTM86vQ=";
      fetchSubmodules = true;
    };
    preConfigure = ''
      substituteInPlace Makefile.in \
        --replace "/bin/rm" "rm" \
        --replace "cp -r ./httpdocs" "cp -LR ./httpdocs"
    '';
  });
}
```

```
$ nix build .#ntopng --no-link

$ ls /nix/store | grep ntopng
9gkk4afk2mfm634y9d49nhj8zgr8ann9-ntopng-git+99588883.drv
gxqs5w39yqzbs3bh4p1khj1ncqwwgx8y-ntopng-git+99588883

$ /nix/store/gxqs5w39yqzbs3bh4p1khj1ncqwwgx8y-ntopng-git+99588883/bin/ntopng --version
Version:        6.3.250210 [Community build]
GIT rev:        :6.3.250210
```
