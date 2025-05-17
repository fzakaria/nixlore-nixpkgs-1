From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Sat, 17 May 2025 18:45:38 +0000
Message-ID: <400351.c2888534226@nixpkgs.nixlore.dev>
In-Reply-To: <400351@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#issuecomment-2888534226
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pkgsLLVM` or `llvm.pkgs` and `pkgsStatic` or `static.pkgs` communicate a sense of "somebody cares about this". It's a _curated_ set of options, with higher chances of actually working. Especially when you set up CI for the LLVM part :).
> 
> But a nice CLI interface for experimentation like `pkgsBolt` shouldn't imply any of that. We'd not only have `useBolt` as an option, but **all** options that you can set on platforms etc.
> 
> This also means that opening an issue like "build failure for `llvm.pkgs.xxx`" is valid. But an issue like "build failure for `useBolt.pkgs.xxx`" is not so much, because it's much less "supported".

Ok so I'm thinking we do a mixture of both. We can have `pkgsLLVM`, `pkgsMusl`, etc for shorthand access so it's easier to access things. For things like bolt, you would do the `useBolt`. We can store the mechanisms for that in variants. Then people can run a CI for it if they want to by setting `allowVariants`. Until that is added, this PR should be fine.
