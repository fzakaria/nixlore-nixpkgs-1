From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuCash reports viewer broken with nvidia on Xorg (workaround available)
Date: Sun, 17 Mar 2024 01:31:24 +0000
Message-ID: <288641.c2002245633@nixpkgs.nixlore.dev>
In-Reply-To: <288641@nixpkgs.nixlore.dev>
References: <288641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288641#issuecomment-2002245633
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround above:

```
WEBKIT_DISABLE_COMPOSITING_MODE=1 gnucash
```

... also works for me.

Interestingly, I get the same error logs whether or not that env var is set:

```
Could not determine the accessibility bus address
DRI driver not from this Mesa build ('23.1.9' vs '24.0.2')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '24.0.2')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '24.0.2')
failed to bind extensions
Failed to create GBM device for render device: /dev/dri/renderD128: Illegal seek
DRI driver not from this Mesa build ('23.1.9' vs '24.0.2')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '24.0.2')
failed to bind extensions
DRI driver not from this Mesa build ('23.1.9' vs '24.0.2')
failed to bind extensions
Failed to create GBM device for render device: /dev/dri/renderD128: No such file or dire
Failed to get GBM device
```

https://bugs.gnucash.org/show_bug.cgi?id=799095 seems like the best bug about this over in Gnucash, but it seems like their suggested solution is the same env var workaround.
