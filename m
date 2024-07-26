From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pypass: Remove nose dependency; modernize
Date: Fri, 26 Jul 2024 18:15:25 +0000
Message-ID: <330222.r2202437786@nixpkgs.nixlore.dev>
In-Reply-To: <330222@nixpkgs.nixlore.dev>
References: <330222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330222#pullrequestreview-2202437786
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 330222` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- pass-secret-service
- pass-secret-service.dist
- pypass (python312Packages.pypass)
- pypass.dist (python312Packages.pypass.dist)
- python311Packages.pypass
- python311Packages.pypass.dist

I’m a bit concerned about carrying a password manager that hasn’t been updated in half a decade and [used `random.choice` to generate passwords as late as 2019](https://github.com/aviau/python-pass/commit/4f694d1455ffc3282ab4c682fd84d66a5a66e5b9), but it seems like `python3Packages.pass-secret-service` is semi‐actively updated and still depending on this. So, this is an improvement, thanks!

Note, though, that it looks like there’s more trouble brewing on the horizon:
```
pypass> /nix/store/niacps3c0qx734l2sw9fgxl5gjm365xs-python3.11-setuptools-70.0.0/lib/python3.11/site-packages/setuptools/dist.py:476: SetuptoolsDeprecationWarning: Invalid dash-separated options
pypass> !!
pypass> 
pypass>         ********************************************************************************
pypass>         Usage of dash-separated 'description-file' will not be supported in future
pypass>         versions. Please use the underscore name 'description_file' instead.
pypass> 
pypass>         By 2024-Sep-26, you need to update your project and remove deprecated calls
pypass>         or your builds will no longer be supported.
pypass> 
pypass>         See https://setuptools.pypa.io/en/latest/userguide/declarative_config.html for details.
pypass>         ********************************************************************************
pypass> 
pypass> !!
```

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
