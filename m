From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Wed, 06 Nov 2024 11:41:59 +0000
Message-ID: <303849.c2459524194@nixpkgs.nixlore.dev>
In-Reply-To: <303849@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2459524194
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading through the comments, I feel settling on one of [@wolfgangwalther's proposed solutions](https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2132304066) would be the way forward.

I very much agree that the current interface suggests arbitrary composability, and if the implementation is not supposed to live up to that suggestion, the interface should be changed to be more clear, for instance by removing nested `pkgsStatic`, `pkgsCross`, or have them throw with an error message detailing how to achieve the intended outcome.

I am personally leaning towards making the current interface work, ie. have all of `pkgsStatic`, `pkgsCross` compose well, as it is very easy to use and would be a backwards-compatible solution.

However, I do not feel qualified making a decision here.

@Ericson2314 could you provide some guidance on progressing here, possibly [in light of the latest changes](https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2135966096)? I think first we should settle on the solution that we want (change the interface or change the implementation), and then see if this PR does address that.

I am interested in this, is there a way I could help out?

edit: Ah, I missed some of the conversation afterwards. It seems this is progressing towards making the current interface compose well. What is left to do here?
