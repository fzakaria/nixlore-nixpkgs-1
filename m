From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `mkYarnPackage`: run `yarn --offline build` in `buildPhase`? Also, avoid IFD when `packageJSON = src + "/package.json"`
Date: Mon, 18 Mar 2024 09:37:49 +0000
Message-ID: <296856.c2003340070@nixpkgs.nixlore.dev>
In-Reply-To: <296856@nixpkgs.nixlore.dev>
References: <296856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296856#issuecomment-2003340070
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I see. Since you are answering so quickly, do you know the source of the ofborg error I'm getting at: https://github.com/NixOS/nixpkgs/pull/296847 ? Quoting:

```
       at /ofborg/checkout/2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-1/lib/trivial.nix:308:24:

          307|   importJSON = path:
          308|     builtins.fromJSON (builtins.readFile path);
             |                        ^
          309|

       error: path '/nix/store/a3n603035bc1gwxawljcbjmbk1wjkfcr-source.drv' is not valid
```

Is it an IFD issue I didn't experience locally? Same error happens in https://github.com/NixOS/nixpkgs/pull/296850
