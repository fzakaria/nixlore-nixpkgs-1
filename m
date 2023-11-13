From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.sensei: patch flaky test
Date: Mon, 13 Nov 2023 02:13:37 +0000
Message-ID: <266911.c1807373913@nixpkgs.nixlore.dev>
In-Reply-To: <266911@nixpkgs.nixlore.dev>
References: <266911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266911#issuecomment-1807373913
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was getting hash mismatches when trying to build locally to test:

```
error: hash mismatch in fixed-output derivation '/nix/store/s05rzrdad9rd2wig3cyvzj0kny33r7hh-5c11026fa48e13ea1c351ab882765eb0966f2e97.patch.drv':
         specified: sha256-zmHZ3pjNxfzTCkP728GYjz0ok2rtjCcQNh5rBZ+6AVg=
            got:    sha256-eUCDvypj2bxTRnHLzrcembLMKHg5c3W3quNfclBDsso=
```

I've fixed this and tried pushing to your branch, but that didn't work for some reason, so I instead pushed directly to `haskell-updates`.  I've replace your replacing commit be36bce31c5b with d1235fcaecc88dfb6, which has been merged into `haskell-updates` in https://github.com/NixOS/nixpkgs/pull/266650 as merge commit 0126d4c46f0806.

Can you try building `sensei` from the new top of `haskell-updates` just to make sure that it looks good?
