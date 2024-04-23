From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: fix PublishAOT failing on .NET7 and above
Date: Tue, 23 Apr 2024 13:48:43 +0000
Message-ID: <306161.c2072371052@nixpkgs.nixlore.dev>
In-Reply-To: <306161@nixpkgs.nixlore.dev>
References: <306161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306161#issuecomment-2072371052
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In patch-nupkgs we do `--add-rpath` instead of `--set-rpath`.  I wonder if we should do the same here?

https://github.com/NixOS/nixpkgs/blob/6d7edef8d2def6997ea8f2ec03f3b0d8223531b4/pkgs/development/compilers/dotnet/patch-nupkgs.nix#L66

I do plan on unifying all this package patching stuff at some point.

Also I'm currently working on a minimal AOT test:

https://github.com/corngood/nixpkgs/commit/dotnet-tests
