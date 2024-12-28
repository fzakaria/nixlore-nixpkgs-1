From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: autofs5
Date: Sat, 28 Dec 2024 12:21:53 +0000
Message-ID: <368669.c2564312218@nixpkgs.nixlore.dev>
In-Reply-To: <368669@nixpkgs.nixlore.dev>
References: <368669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368669#issuecomment-2564312218
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears there's an upstream patch for that that's missing from the nixpkg. This overlay works:

```nix
_: prev: {
  autofs5 = prev.autofs5.overrideAttrs (_: pattr: {
    patches =
      pattr.patches
      ++ [
        (prev.fetchpatch {
          url = "mirror://kernel/linux/daemons/autofs/v5/patches-5.2.0/autofs-5.1.9-Fix-incompatible-function-pointer-types-in-cyrus-sasl-module.patch";
          hash = "sha256-erLlqZtVmYqUOsk3S7S50yA0VB8Gzibsv+X50+gcA58=";
        })
      ];
  });
}
```

Maybe you could add to the package and PR? (I'm currently very short on time)
