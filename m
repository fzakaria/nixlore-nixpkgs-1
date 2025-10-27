From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Mon, 27 Oct 2025 07:37:52 +0000
Message-ID: <422272.c3449889614@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#issuecomment-3449889614
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After thinking about it a bit more, I've realized that a recursive submodule that doesn't set `visible = "shallow"` but uses `either` in its definition is no less already broken than a submodule that has an option with a description that throws an evaluation error but gets away with it because it's nested in an `either`. Both such types should be fixed, because the fact that they're currently undocumented is a limitation that we want to lift.

Which is to say, this type

```nix
childModule = types.submodule {
  options.foo = mkOption {
    type = types.str;
    description = "A string option";
  };
  options.child = mkOption {
    type = types.either types.str childModule;
    description = "A string or child submodule";
  };
};
```

is just as broken as this type:

```nix
someOption = mkOption {
  type = types.either types.str (types.submodule {
    options.foo = mkOption {
      type = types.str;
      description = functionThatDoesntExist "A string option";
    };
  };
  description = "A string or submodule";
};
```

Both of them get away with it today, both of them will have an issue with this PR, both of them are buggy and should be fixed regardless of this PR.
