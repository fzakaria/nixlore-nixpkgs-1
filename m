From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.11] gerrit: 3.10.2 -> 3.10.3
Date: Sun, 01 Dec 2024 00:02:53 +0000
Message-ID: <360562.c2509482654@nixpkgs.nixlore.dev>
In-Reply-To: <360562@nixpkgs.nixlore.dev>
References: <360562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360562#issuecomment-2509482654
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know the software at hand these sound rather significant with potential for breakage.

> - Replace custom encoder with the standard JDK encoder, drastically improving I/O processing performance across the library.

> - Use prebuilt protobuf toolchain to avoid building protoc from source.

> - Plugin changes

And the sub-component/dependencies updates.

This is totally fine for unstable/master of course but for stable we need to consider spacebar heaters.

Unless there is very good reason to update (i.e. this fixes a critical bug that users cannot be expected to bear until the next release), I don't see a reason to backport any such updates.

Stable is only stable because it only changes when and where it's necessary. If we backported all not strictly necessary changes too, we'd just have another unstable.

> should we compile Gerrit from source

That'd be great but not required.

> cherry-pick only the security fixes and maintain our own Gerrit version?

That would actually be the ideal but this is not at all expected of maintainers and rarely practised.

> It's already hard to get trivial things into nixpkgs. Please don't add more effort than needed to contributors.

There's a big difference between getting a potentially breaking change into unstable/master and stable and the latter should rightfully face a little more friction.

> If you are not comfortable with merging this one, then that's fine, but please don't block it (not sure if "changes requested" does that). Leave the decision to the maintainers then.

Others are of course free to dismiss my review.
