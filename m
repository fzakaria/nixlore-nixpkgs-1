From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add meta.mainProgram to (almost) all packages with a single binary
Date: Sun, 26 May 2024 14:09:07 +0000
Message-ID: <297084.c2132236876@nixpkgs.nixlore.dev>
In-Reply-To: <297084@nixpkgs.nixlore.dev>
References: <297084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297084#issuecomment-2132236876
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hm, this link seems dead?

ah, i renamed the repository once it turned into a slightly more general tool; I've now updated the link to again point at the version which was used for this PR (if you want to use it, be aware it's very much single-purpose & brittle)

> i'm seeing some seemingly trivial cases like keepassxc and visidata not have the attribute set yet.

neither of these are "trivial" for the purposes of this PR; they both provide more than one binary (an easy way to check this is to use search.nixos.org, which uses the same `programs.sqlite` file to provide the "programs provided" listing).

I had deliberately excluded such packages which provide a binary named identically to their `pname` attribute, since that program is not always the actual "main program" in any intuitive sense (a good counterexample being the `coreutils` package providing a `coreutils` binary), so a wholly automated update would have likely led to unexpected (& unintended) consequences.
