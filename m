From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Chicken: fix env vars
Date: Thu, 12 Sep 2024 16:51:24 +0000
Message-ID: <341237.c2346793193@nixpkgs.nixlore.dev>
In-Reply-To: <341237@nixpkgs.nixlore.dev>
References: <341237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341237#issuecomment-2346793193
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well... this is just all an utter mess.

This is just how things go normally.  You have to explain elaborately what is exactly the case that you want to fix.  Your title "fix env vars" is very generic.  I also have a bit trouble understanding your case.  If you are talking about manually adding eggs, that are not packaged in nixpkgs yet, then you may have a point.  All upstream eggs are already packaged and ready to use.

I am sure we could gladly use your help but have to show what is currently not working.  The best scenario would even be to provide a testcase in form of code, not only would that help us to understand your situation but it could help us see if we break such functionality in the future.


> To put it into a code example, this would fail currently, but is fixed with the patch:
>  export CHICKEN_INSTALL_REPOSITORY=$HOME/.local/chicken/eggs
>  export CHICKEN_REPOSITORY_PATH=$HOME/.local/chicken/eggs
>  chicken-install utf8


You should not need to imperatively install eggs, which are already packaged. For example

```
nix-shell -p chicken chickenPackages.chickenEggs.utf8 --run "csi -e '(import utf8)'"
```

works for me and with that csi I am able to access the utf8 package.
For manual packages, you may have a point but anything that just involves already packaged eggs and evaluating code in geiser on them already works.
