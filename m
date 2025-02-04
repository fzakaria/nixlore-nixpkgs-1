From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Tue, 04 Feb 2025 16:51:05 +0000
Message-ID: <376988.c2634533879@nixpkgs.nixlore.dev>
In-Reply-To: <376988@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#issuecomment-2634533879
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reading through the motivation for this PR, it sounds like what we're doing is **incorrect**, because some parts of the elaborated platform **should not** be manually defined:

Yes.

> Therefore, a fully-elaborated platform should not be assigned to `hostPlatform` or `buildPlatform`?

Correct.

> I guess in our case we should just inherit the platform's `system` string.

Yes, that would be best.

> It just feels odd that these options existed in a form that appeared _intended_ to accept an elaborated platform, but now we're saying they should only be assigned a simple platform string.

Yes, fully agree. I do think that specifying things as "build" and "host" is an improvement over "localSystem" and "crossSystem", but imho using the exact same term as on the `pkgs.stdenv.xxxPlatform` side is heavily misleading. I'd say the fact that this interface allowed passing elaborated systems and invited users to do is the "incorrect thing", but you can't reasonably expect to understand that you shouldn't do it given the names. But ultimately it doesn't matter, which part is incorrect and which isn't - it clearly works against the intentions of `pkgs/top-level`.

---

Let me come back to this:

> We should consider reverting this again, so that we can find a reliable solution.

We have at least 3 downstream projects breaking on this and I have a feeling that some might wait to see what happens here: If this gets reverted, they won't need to fix it on their side.

So in any case, we should make a call about this soon. I still stand to my opinion above, and I guess @roberth would still suggest to revert. Thus, it would help if others could chime in on that matter, to get more opinions on "revert or not".
