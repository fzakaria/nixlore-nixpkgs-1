From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] modules: Add `_prefix` module argument, improve error, add docs
Date: Mon, 21 Apr 2025 12:49:50 +0000
Message-ID: <398839.c2818348474@nixpkgs.nixlore.dev>
In-Reply-To: <398839@nixpkgs.nixlore.dev>
References: <398839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398839#issuecomment-2818348474
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Does this work with `submoduleWith` ?

Yes, it is the prefix of a `submodule`/`submoduleWith` that shows up in the error message. They're the same in that regard.

> * Should  `_prefix` allow the same logic as `specialArgs._class` (conditional imports) and therefore also be passed down as specialArg?

I think both are top level `evalModules` args and they're treated the same. In https://github.com/NixOS/nixpkgs/pull/395141 we decided to simplify it to be a built-in argument instead of an addition to `specialArgs`. This one behaves the same.
We don't need functionality like merging or overriding, so I don't think we need a heavier solution like `_module.args` either.
