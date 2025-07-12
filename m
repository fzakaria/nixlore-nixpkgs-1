From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.getExe, writeTextFile, makeScriptWriter: allow `lib.getExe` to return the store path of bare scripts
Date: Sat, 12 Jul 2025 12:15:11 +0000
Message-ID: <424558.c3065155988@nixpkgs.nixlore.dev>
In-Reply-To: <424558@nixpkgs.nixlore.dev>
References: <424558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424558#issuecomment-3065155988
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already did give an example, but I'll flesh it out in more detail:

I have a flake-parts-based flake, and I want to add an app to it:
```
apps.myapp = {
  type = "app";
  program = pkgs.writeScript "myapp" "someprogram arg1 arg2 | anotherprogram";
};
```

Flake-parts is using `lib.getExe` when the value given is not a string (since nix won't accept a non-string `program` anyway), as an attempt to, well, "get the executable." But this doesn't work. I'm *forced* to use `pkgs.writeScriptBin` (or wrap it in `"${...}"` just to force it to a string), even though I'm well aware this will definitely never be treated like a package.

You could argue this is a flake-parts issue, but they simply don't have the information necessary to fix it even if they tried.
