From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.80.0 breaks some packages
Date: Sat, 10 Aug 2024 13:10:31 +0000
Message-ID: <332957.c2281678988@nixpkgs.nixlore.dev>
In-Reply-To: <332957@nixpkgs.nixlore.dev>
References: <332957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332957#issuecomment-2281678988
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`staging` queues up changes for `staging-next`, and indeed it’s a real pain to build anything on top of `staging`. Whenever `staging` is merged into `staging-next`, however, Hydra works on building everything; that’s how we track regressions and make sure everything is working okay before merging into `master`. So as long as you’re not testing things right as a new `staging-next` cycle starts, `staging-next` should at least have `stdenv` and other critical build tools to test changes with.

The bandwidth use unfortunate, but not really specific to `staging`; testing release branch backports also uses a lot of bandwidth if you’re on unstable, and you’ll have to download all those new outputs anyway once `staging-next` merges into `master`.

(I’m not necessarily disagreeing that it could be easier to test stuff, but I’m not sure how we could accomplish it in a way that wouldn’t further increase the already too‐big workload on the people who drive wide‐scale `staging` changes like this.)
