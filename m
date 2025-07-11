From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2025-05-18: Python 3.13
Date: Fri, 11 Jul 2025 00:36:00 +0000
Message-ID: <408185.c3059724838@nixpkgs.nixlore.dev>
In-Reply-To: <408185@nixpkgs.nixlore.dev>
References: <408185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408185#issuecomment-3059724838
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python-wheel library was updated from 0.45.1 to 0.46.1, but the hash was never changed, could this be a problem with the update tooling? It's also possible that the tag was changed after these changes, so I wanted to ask here.

@mweinelt Check this commit https://github.com/NixOS/nixpkgs/commit/b2fc3a5923ff2 

I found an issue when building the python-wheel from source:
```
error: hash mismatch in fixed-output derivation '/nix/store/hjvnmjmkmcaldyskp24gab42zf0qcfld-source.drv':
         specified: sha256-tgueGEWByS5owdA5rhXGn3qh1Vtf0HGYC6+BHfrnGAs=
            got:    sha256-iyGfGr3pLVZSEIHetjsPbIIXkuXrmIPiSqqOw31l9Qw=
error: 1 dependencies of derivation '/nix/store/5946268h696fsfbv2i0hrgr5dr2ckqdl-python3.13-wheel-0.46.1.drv' failed to build
```

I opened https://github.com/NixOS/nixpkgs/pull/424195 to pull in the latest changes from python-wheel 0.46.1
