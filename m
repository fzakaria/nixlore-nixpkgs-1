From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce 10.13 Libc
Date: Mon, 19 Aug 2024 16:01:50 +0000
Message-ID: <273012.c2296922428@nixpkgs.nixlore.dev>
In-Reply-To: <273012@nixpkgs.nixlore.dev>
References: <273012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273012#issuecomment-2296922428
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It mostly depends on what we want to do. Unless the source releases are being moved to by-name in the refactor there's no harm in having the 10.13 source builds.

In my current branch, the source releases I’m using have been moved to the `by-name` hierarchy. The other ones are being left in place as stubs and will eventually be removed. Private headers can be copied from the source release source. There is a helper on the SDK package to get the source associated with that SDK (`apple-sdk.sourceRelease <repo name>`). That doesn’t always work (because the source releases are a mess), but it’s often good enough.

There are a few exceptions. darwin.bsdmake has been switched to bmake, which is the non-Apple distribution of BSD Make. darwin.ICU is (probably) going to provide a stub `libicucore.dylib` that reeexports icu’s dylibs. I haven’t gotten to that part yet. The rest of the source releases are being updated to the latest versions (with patches as necessary).

> However, since we'll be moving stdenv to the SDK, be that 10.12, 10.13 or more recent, there's not much use to them as-is I think. The interesting work going forward would be seeing what parts of the SDK we can build and overlay, creating a partially from-source frankenSDK.

When I first started working on it, I tried to pull headers from the source releases. I got to xnu and stopped because of differences. Having to patch the source releases with headers from the SDK seemed like it defeated the point. If someone does want to create an apple-sdk_src, the infrastructure is still in place to do that. It’s currently only used for AvailabilityVersions, but it should work with any designated package that has a passthru `injectFramework` function.
