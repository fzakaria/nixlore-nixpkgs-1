From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] security-wrapper: Fix dependencies
Date: Sun, 15 Sep 2024 22:14:19 +0000
Message-ID: <338432.c2351810186@nixpkgs.nixlore.dev>
In-Reply-To: <338432@nixpkgs.nixlore.dev>
References: <338432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338432#issuecomment-2351810186
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me maybe explain why I called the idea a hot patch and you can tell me where I misunderstood.

As far as I understand it @Aleksanaa 's suggestion to remove nix-support/propagated-build-inputs concerns only the security-wrappers derivation, which imho **is** a hot patch at best, since it just mitigates the issue here, but nowhere else. Unless only the security-wrappers ever use  pkgStatic, which I tend to doubt, there are probably more such incorrect runtime dependencies.

So imho there seems to be underlying issue here in which statically build derivations for linking reasons need to assume all buildInputs have to be propagated instead of just those that are libraries and propagated by all derivations instead of just those that are libraries.

So I am asking: does this all-inclusive propagation include all types of outputs or maybe just those named "out" or "lib", because then my earlier idea of linuxHeaders having only a dev output might not be so wrong after all, right?
