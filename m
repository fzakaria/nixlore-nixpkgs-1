From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make(Binary)Wrapper: record created wrappers
Date: Fri, 19 Jul 2024 21:42:42 +0000
Message-ID: <314937.c2240246448@nixpkgs.nixlore.dev>
In-Reply-To: <314937@nixpkgs.nixlore.dev>
References: <314937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314937#issuecomment-2240246448
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not certain whether this writes into the "right" output.

Before I started trying to figure out how to support multiple outputs here, the first draft of this wrote these into `${!outputBin}`.

For a bit, I had myself convinced that automatic and manual `moveToOutput` behavior would break some of the linkages here (leaving the record in the wrong output and pointing at a stale path) unless we could either figure out how to write the record into the correct output from the start, or perhaps relocate them during fixup.

Now I'm starting to think it may be okay not to sweat this much, since wrappers should _also_ get broken by moveToOutput (probably leading packages that need both to create wrappers directly in the correct output in postFixup or later). Based on that assumption, I've force-pushed to update this to try to just discover the store path prefix that the wrapper is being written to, and record the wrapper within that output.

(The risk of multi-output handling breaking this linkage is technically still here, but any package with this problem likely already has broken wrappers and I suspect that fixing the wrapper will generally fix the record?)
