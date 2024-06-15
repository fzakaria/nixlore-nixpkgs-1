From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: Add patch to fix missing `Lerc` in libtiff-4.pc
Date: Sat, 15 Jun 2024 21:00:31 +0000
Message-ID: <320105.r2120952470@nixpkgs.nixlore.dev>
In-Reply-To: <320105@nixpkgs.nixlore.dev>
References: <320105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320105#pullrequestreview-2120952470
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Code LGTM; thank you for the thorough work! Some caveats/questions:

- The patch hasn't been accepted upstream yet. It might be prudent to wait for that to happen before adding it.
- Which situation does this fix in nixpkgs? Is Lerc in nixpkgs' libtiff already not working? (If so, which commit broke it?) Another way to think about it is: would it be possible to add a test for this to demonstrate what the patch fixes?
- Does this remove the need for `lerc` in `buildInputs`? Is it equivalent? Complementary? Or just not related to that line?
- We'll probably want a "TODO" comment marking this for `git revert` once the [upstream patch](https://gitlab.com/libtiff/libtiff/-/merge_requests/633) is in the latest release of libtiff.
