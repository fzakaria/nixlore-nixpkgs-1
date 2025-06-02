From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtheora: fix ARM build
Date: Mon, 02 Jun 2025 21:51:05 +0000
Message-ID: <413319.c2932636120@nixpkgs.nixlore.dev>
In-Reply-To: <413319@nixpkgs.nixlore.dev>
References: <413319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413319#issuecomment-2932636120
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, it seems something else broke the build completely on `staging` (as compared to `master` where I initially did my testing), by breaking a dependency; trying to bisect but it is unrelated to this change:

```
       > configure: error: cannot compute suffix of object files: cannot compile
       > See 'config.log' for more details
       For full logs, run:
         nix log /nix/store/i3vyj3yikwc6jf51734xj98b1f8mw443-glibc-nolibgcc-armv7l-unknown-linux-gnueabihf-2.40-66.drv
```

Update: known bug https://github.com/NixOS/nixpkgs/pull/399014#issuecomment-2934412190
