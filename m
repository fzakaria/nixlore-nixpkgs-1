From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.langchain-openai: init at 0.1.17
Date: Thu, 18 Jul 2024 18:54:13 +0000
Message-ID: <328207.c2237323438@nixpkgs.nixlore.dev>
In-Reply-To: <328207@nixpkgs.nixlore.dev>
References: <328207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328207#issuecomment-2237323438
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apologies for how many loops we're performing.
> 
> If you run `nix-build -A python312Packages.langchain-community` you'll see that the checkout fails and falls back on langchain==0.2.9.
> 
> I had to look back in the commit history to find the correct fix:
> 
> ```nix
>     rev = "langchain-community==${version}";
>     hash = "sha256-r0YSJkYPcwjHyw1xST5Zrgg9USjN9GOsvhV97imSFCQ=";
> ```
> 
> There was a broad change a month ago that started checking out `refs/tags/langchain-community==...` and that was the start of the breakage.
> 
> I tested my suggestion and it builds and checks properly. (Now if I only could figure out suggesting changes in a PR...)

But isn't all of this fixed in https://github.com/NixOS/nixpkgs/pull/328207/commits/0d32e0b76ab441c0b797fc035950824cd068cc88 ?
