From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docuseal: init at 2.1.7
Date: Thu, 09 Oct 2025 15:47:15 +0000
Message-ID: <266880.c3386407521@nixpkgs.nixlore.dev>
In-Reply-To: <266880@nixpkgs.nixlore.dev>
References: <266880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266880#issuecomment-3386407521
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Stunkymonkey @MatthewCroughan 

It seems like this package can't build for darwin, so that should be resolved or `meta.broken` should have `lib.platforms.darwin` (otherwise we can also just narrow `meta.platforms` to `lib.platforms.linux`)

From aarch64-darwin logs

```text
error: Cannot build '/nix/store/bzvscyfl037gmwqys669gws44yf494cc-ruby3.4-cuprite-0.15.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5waj8dg4fi70dfaw7r61cdpacirisqvg-ruby3.4-cuprite-0.15.1
error: Cannot build '/nix/store/w9l878zri901nn8xvhnwh3qga8pyvh89-docuseal-gems.drv'.
       Reason: 35 dependencies failed.
       Output paths:
         /nix/store/wc2k4iygw7d03ma1w3iljks4cyd2ckfn-docuseal-gems
error: Cannot build '/nix/store/nmqfnnlr31gdnnjq3fplmn0g443dfbya-docuseal-web-2.1.7.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0xwrmcf3aslvph3qc6qsknwrfn5hbd88-docuseal-web-2.1.7
error: Cannot build '/nix/store/q5a3c675cvp3p4pa955sjy350z7ybia4-wrapped-ruby-docuseal-gems.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0ccxxna4pd9cha70ldrlk0fzjygmdic3-wrapped-ruby-docuseal-gems
error: Cannot build '/nix/store/wg02640amdynkbdbgsc3s95sp63ccbib-docuseal-2.1.7.drv'.
       Reason: 3 dependencies failed.
       Output paths:
         /nix/store/yxlgjswyws0yvah27dd3f4h09flrxykc-docuseal-2.1.7
error: Cannot build '/nix/store/75aq2a4h26brqnsx3gxn3s747xs103ip-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/y1748f9bp2y418fn1bxxvn1pj38k9m11-review-shell
1 package failed to build:
docuseal
```
