From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo-runner: 3.5.1 -> 4.0.1
Date: Mon, 04 Nov 2024 15:58:37 +0000
Message-ID: <352928.c2455090921@nixpkgs.nixlore.dev>
In-Reply-To: <352928@nixpkgs.nixlore.dev>
References: <352928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352928#issuecomment-2455090921
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 4.0.1 includes breaking changes. Do not merge this PR when breaking changes are not allowed, see #339153.
> 
> (Breaking changes are not allowed until November 8, sry if you're going to wait for this PR to be merged)

Not sure where you are getting November 8 from, but this is not the correct date.
On November 8 the only branch that will be unrestricted from the breaking change restriction is `staging`.
This PR here is targeting `master`, not `staging`.
`master` will be unrestricted after branch-off, on November 14.

Additionally, the breaking change you are referring to is technically a security fix.
I just did not feel like flagging it as such via the `1. severity: security` label.

And finally, `forgejo-runner` is a leaf package. No other package depends on it.

I am not willing to go into `24.11` with an EOL version.

---

I'll look into why the VM test is all of a sudden failing and try to fix it.
I can't remember it failing when I created this PR (otherwise I wouldn't have ticked the "Tested, as applicable" checkbox), but I am able to reproduce it consistently on the machine I am currently on.

When this is sorted, I'll go forward with merging this PR.
If for reasons that aren't clear to me yet this is deemed the wrong call here, I am fine with a revert and will look into the alternatives.
