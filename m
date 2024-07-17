From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Prevent some rebuilds for future Nix reformats
Date: Wed, 17 Jul 2024 09:13:03 +0000
Message-ID: <326430.c2232825749@nixpkgs.nixlore.dev>
In-Reply-To: <326430@nixpkgs.nixlore.dev>
References: <326430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326430#issuecomment-2232825749
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even if the formatting isn't perfect, having a standard enforced formatting is better

As you've read, I agreed with this part.
However, considering that this aspect of the formatter is still subject to change, it seems that you have the priority inversed:

> than the current churn.

Unnecessary formatter-induced churn is not ok. If the formatter doesn't behave correctly, or some aspects of it are still in development, don't both users with it.
I'm glad we've found this issue early, so that we can resolve it before bothering others with bad layouts and unnecessary churn.

> I don't think we need to block on this.

So I think we should block on this, fix the formatter, and do another pass.



> Considering that these cases you highlighted are somewhat rare

I assume you haven't run nixfmt on the whole repo.
There's two of them in this small PR, and I would expect more `runCommand` calls to be affected, because often it's just a single  `nativeBuildInputs` for simple tests.
But you're right, we should be doing more testing ;)
