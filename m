From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.5.57 -> 1.6.30
Date: Tue, 19 Nov 2024 16:30:16 +0000
Message-ID: <349683.c2486193256@nixpkgs.nixlore.dev>
In-Reply-To: <349683@nixpkgs.nixlore.dev>
References: <349683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349683#issuecomment-2486193256
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My thoughts on this:

1. Upstream seems to work on updating to newer versions of dependencies but only commits to maintaining pinned versions in their released versions. That's why I felt that the pre-release version was the best equilibrium to be in: we have a better chance that quarto is compatible with the versions we maintain, and we can (with tact), report or contribute fixes upstream to deal with newer versions when necessary. We still haven't had enough time to conclude whether this policy works better or not with the quarto package.

2. What should we do about pandoc being on an older version? I view it similarly to other situations when we have some package that is depended upon and is hard to update; at some point, it will be updated, and in the meantime if someone cares enough to maintain it, we package the new version as its own derivation.

3. On packaging a newer version of pandoc from source or as a binary: in theory I also prefer source. In practical terms, I'm not a Haskell user, but I can try to start with the pandoc-cli-3_4 Haskell package and find a consistent dependency set which will build, with the blessing of Haskell maintainers. Otherwise, I don't mind packaging a binary and maintaining it in the meantime.

4. I have not had the time to create this package yet. So whether to mark this broken or not, I don't have a strong opinion. It sounds like this pandoc incompatibility is serious enough that it's bitten folks, so it feels reasonable to mark it broken with a message on what needs to happen to unbreak it.
