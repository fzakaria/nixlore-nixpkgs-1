From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmobar: mutually recursive outputs with znver3 cpu microarch enabled and llvm backend
Date: Fri, 06 Jun 2025 21:58:29 +0000
Message-ID: <414362.c2950909023@nixpkgs.nixlore.dev>
In-Reply-To: <414362@nixpkgs.nixlore.dev>
References: <414362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414362#issuecomment-2950909023
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was pointed out to me on the NixOS discord that adding an overlay like:

```
              xmobar = final.haskell.lib.compose.overrideCabal (drv: {
                enableSeparateBinOutput = false;
              }) hsuper.xmobar;
```
added to the `extend` call will fix the problem. But, this isn't a very satisfying solution. I'd still like to understand/fix the underlying discrepancy. 🤔
