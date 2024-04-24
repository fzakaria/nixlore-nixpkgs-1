From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 1.21.11-1 -> 7.0.0
Date: Wed, 24 Apr 2024 16:14:43 +0000
Message-ID: <306341.c2075334636@nixpkgs.nixlore.dev>
In-Reply-To: <306341@nixpkgs.nixlore.dev>
References: <306341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306341#issuecomment-2075334636
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks Emily! The version fix still wasn't sufficient unfortunately, and fixing the test obscured it. :/ I improved the test so we can verify the returned version matches the package version.

Can you elaborate what you mean by "fixing the test obscured it"?
Did you apply the whole diff I send you or only parts of it?

> I also hardcoded the version from our package instead of using their git detection. The deepClone is slow and this allows for completely removing it in favor of a simple fetcher.

I am heavily against that.
We specifically went that route in #300981, and I thought I had your approval on that.

In `nixos-23.11` we had multiple version bumps that used commit revs instead of release tags.
`git describe` would have helped a lot.

Think 3206d851a6279ed361022027bc1d6ac5a8d42f14.

I don't consider `deepClone` being slow all that bad, since it isn't user-facing.
But let me look into making it faster, downloading only the bare minimum for an actually helpful `git describe` to work, if that's alright with you.

> This release is considered an LTS and they will now have two releases moving forward. Do we want to stay on this LTS or support multiple versions when the next version comes out?

> I propose the following, if multiple version support is wanted: Have a `forgejo_<major version>`, i.e `forgejo_7`attribute for each LTS, and then just `forgejo` for the latest release(LTS or not).
> [...]

I am in favor of maintaining multiple releases, because we have to care about `nixos-stable` (`23.11`, `24.05`, ...) as well, not just `nixos-unstable`.

But how about moving the discussion to a dedicated issue, away from this PR?
We don't need to action right now, especially with #303285 in mind.

---

I hope my response doesn't seem too harsh :(
