From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stig
Date: Wed, 10 Jul 2024 08:28:57 +0000
Message-ID: <295532.c2219881361@nixpkgs.nixlore.dev>
In-Reply-To: <295532@nixpkgs.nixlore.dev>
References: <295532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295532#issuecomment-2219881361
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stig works for me with this overlay:
```
            stig = prev.stig.overrideAttrs (_: rec {
              version = "0.12.10a0";
              src = prev.fetchFromGitHub {
                owner = "rndusr";
                repo = "stig";
                rev = "v${version}";
                sha256 = "sha256-lSFI4/DxWl17KFgLXZ7c5nW/e5IUGN7s8Gm6wTM5ZWg=";
              };
              meta.broken = false;
              dontUsePytestCheck = true;
            });
```

I think since https://github.com/rndusr/stig/commit/0ffe2a3e6bccf7923576ec4b1631eeaa9cf34871 addresses https://github.com/rndusr/stig/issues/214#issuecomment-1996790110
