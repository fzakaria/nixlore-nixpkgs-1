From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] renode: use buildDotnetModule
Date: Fri, 04 Jul 2025 14:28:19 +0000
Message-ID: <419116.c3036495214@nixpkgs.nixlore.dev>
In-Reply-To: <419116@nixpkgs.nixlore.dev>
References: <419116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419116#issuecomment-3036495214
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@znaniye we never got a response from the maintainer (@otavio).  Would you be interested in adding yourself as a second maintainer, since this is such a big change?

Does `renode-bin` exist only because `renode` is marked insecure?

> Note that I had to describe the unstable package in its entirety because using overrideAttrs with buildDotnetModule wouldn’t work correctly, since it would write the deps.json into the renode directory.

So even if you override `nugetDeps`, it doesn't use the correct deps file?

Even if we can't get that to work, there are still ways to reduce the duplicate code, for example by making a function in a `common.nix` and calling it from both packages.
