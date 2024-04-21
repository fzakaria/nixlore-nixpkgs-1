From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeShellWrapper cannot be used with buildEnv when cross-compiling
Date: Sun, 21 Apr 2024 17:46:29 +0000
Message-ID: <305668.c2068146472@nixpkgs.nixlore.dev>
In-Reply-To: <305668@nixpkgs.nixlore.dev>
References: <305668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305668#issuecomment-2068146472
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you use `foo` from `pkgs.callPackage ({ foo }: ... ) {}`, then `foo` will be spliced, and the correct variant of the package will be selected when you reference it in `nativeBuildInputs`. If you don't splice it then it will use the literal package that you passed it (which in your case is for the `host` platform). So I believe this is working as intended.

You can also explicitly pick the variant from `buildPackages` yeah, but that kind of defeats the purpose of `nativeBuildInputs`. There were even some proposals of making unspliced packages in `nativeBuildInputs`and such an evaluation-time warning/error.
