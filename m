From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ceph PyO3 tracking issue
Date: Sun, 19 Oct 2025 20:10:23 +0000
Message-ID: <380823.c3419922760@nixpkgs.nixlore.dev>
In-Reply-To: <380823@nixpkgs.nixlore.dev>
References: <380823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380823#issuecomment-3419922760
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've created [#453581](https://github.com/NixOS/nixpkgs/pull/453581). According to an OpenSSL contributor ([openssl/openssl#28945 (comment)](https://github.com/openssl/openssl/pull/28945#issue-3526273488)), the memory leak reports seem to be false positives caused by the leak checkers.

@limwa  Yes if it's a false report, best to just disable that test, thanks!

> If I summed that up correctly then our options are:

@benaryorg Sounds right to me. I don't really have a big opinion on which option to go for.

Is the backporting of the patch easy? I don't use _cephadm_ or _dashboard_ either. I mainly care that Ceph doesn't break for us, you, etc.

Do you think the "we'd have to carry the Python 3.11 related issues from https://github.com/NixOS/nixpkgs/issues/442652 via vendored stuff for another half year which is kind of a footgun" might get us in some way? I'd hope that after/inside the 25.11 release, the Python versions don't change any more and point releases to libraries do not break the compat.
