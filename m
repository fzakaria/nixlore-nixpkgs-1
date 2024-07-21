From: "Lcchy" <Lcchy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why is linting a build error in writers.writePython3?
Date: Sun, 21 Jul 2024 22:07:44 +0000
Message-ID: <269811.c2241789373@nixpkgs.nixlore.dev>
In-Reply-To: <269811@nixpkgs.nixlore.dev>
References: <269811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269811#issuecomment-2241789373
X-GitHub-Login: Lcchy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also like to have the ability to deactivate the error on check at least per script or globally with a simple override, for all writers.
Atm I also don't see another way than to override the entire writer function which is not great for maintenance.

The choice of linter will always be opinionated (flake8 limits comment line-lengths, black doesn't .. etc) and so I feel it should be possible to bypass the check.
`# flake8: noqa` does work for python but this issue is true for all languages.

My experience with nix is very recent but I would be up for contributing such a change if there's interest.

EDIT: 
I have tried to do a minimal override but I haven't been successful.
```
  modifications = final: prev: {
    writers = prev.writers // {
      makeScriptWriter = { interpreter, check ? "", makeWrapperArgs ? [], ... }@args:
        nameOrPath: content:
          prev.writers.makeScriptWriter (args // { check = ""; }) nameOrPath content;
    };
  };
```
If there is such a simple way to deactivate all checks I think that would be good enough for me.
