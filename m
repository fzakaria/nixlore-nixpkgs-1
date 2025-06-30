From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs: special node-gyp patch is only being used by npmConfigHook
Date: Mon, 30 Jun 2025 14:18:38 +0000
Message-ID: <385035.c3019347455@nixpkgs.nixlore.dev>
In-Reply-To: <385035@nixpkgs.nixlore.dev>
References: <385035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385035#issuecomment-3019347455
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, the following workaround did the trick for me.

```nix
importNpmLock.buildNodeModules {
  npmRoot = ./.;
  inherit nodejs;
  derivationArgs = {
    NIX_NODEJS_BUILDNPMPACKAGE = "1";
  };
};
```

Maybe the fix could also be simplified by just adding this to the arguments passed to `mkDerivation` within `buildNodeModules` instead of all the individual hook scripts?
