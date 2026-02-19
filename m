From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trunk: missing dart for SCSS.
Date: Thu, 19 Feb 2026 01:49:26 +0000
Message-ID: <408053.c3924210918@nixpkgs.nixlore.dev>
In-Reply-To: <408053@nixpkgs.nixlore.dev>
References: <408053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408053#issuecomment-3924210918
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this problem a while ago. Adding `dart-sass` to the path fixed the issue.

If you are working in a nix-shell, you can just add `dart-sass` to the packages:
```nix
...
mkShell {
  packages = [ trunk dart-sass ];
};
...
```

And trunk should find it:

```bash
$ trunk tools
sass
    Installed Version: 1.97.3
    Default Version: 1.69.5
    Download URL: https://github.com/sass/dart-sass/releases/download/1.69.5/dart-sass-1.69.5-linux-x64.tar.gz
    Location: /nix/store/3a0akbclq2sxvpfc0qvhgf0xp5k210ip-dart-sass-1.97.3/bin/sass
```

The cause of this issue can be found in the log:
```
...
NixOS cannot run dynamically linked executables intended for generic
...
```
Which means trunk downloaded a dynamically linked binary that does not run natively on NixOS.

I created a PR a while ago to fix this issue. #411652
