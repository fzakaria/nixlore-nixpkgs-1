From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: build from source
Date: Fri, 03 Jan 2025 11:52:26 +0000
Message-ID: <369346.c2569108339@nixpkgs.nixlore.dev>
In-Reply-To: <369346@nixpkgs.nixlore.dev>
References: <369346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369346#issuecomment-2569108339
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a good point. I think for nixpkgs, packages built from source are preferred to consuming upstream builds, except in cases where it is very difficult or time consuming. In this case, the build doesn't take very long, however it pulls in both Rust and Go toolchains, which is a bit unfortunate.

I originally copied the license from the existing package, but reading through the [text in the repository](https://github.com/anyproto/anytype-ts/blob/0d6042fde4a159f43d190a55a3e5e85b79cfc7f9/LICENSE.md), it seems to me that it would fall under nixpkgs' `unfreeRedistributable`, in which case we can cache it just fine.
