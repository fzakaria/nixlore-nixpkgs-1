From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeShellWrapper cannot be used with buildEnv when cross-compiling
Date: Sun, 21 Apr 2024 09:31:34 +0000
Message-ID: <305668.c2067977343@nixpkgs.nixlore.dev>
In-Reply-To: <305668@nixpkgs.nixlore.dev>
References: <305668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305668#issuecomment-2067977343
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure this is because `makeShellWrapper` is not being spliced. You need to use `buildEnv` and `makeShellWrapper`from `callPackage` for splicing to work.
