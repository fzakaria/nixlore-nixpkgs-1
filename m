From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-source-releases: always use python3Minimal
Date: Thu, 02 May 2024 12:28:37 +0000
Message-ID: <306697.c2090377356@nixpkgs.nixlore.dev>
In-Reply-To: <306697@nixpkgs.nixlore.dev>
References: <306697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306697#issuecomment-2090377356
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm actually fine with overriding it for all the source releases rather than the ones that strictly need it but it would be slightly nicer not to end up with pretty much always needing two copies of Python in the store.

Wouldn’t it only be pulled into the store as a build-time dependency?

> Would it be hard to switch to non-minimal Python after bootstrapping?

The way the source releases are implemented in `darwin-packages.nix` doesn’t expose a way to override Python for all of the packages. They’re only exposed individually. It may be something to consider for the SDK refactor. There’s going to need to be a way to override the source-release packages in bulk anyway. Maybe the bootstrap could reuse that.
