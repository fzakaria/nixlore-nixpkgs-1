From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz-after-bootstrap: init at & 5.6.4 add to release blockers
Date: Thu, 20 Mar 2025 21:33:53 +0000
Message-ID: <391569.r2704174442@nixpkgs.nixlore.dev>
In-Reply-To: <391569@nixpkgs.nixlore.dev>
References: <391569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391569#pullrequestreview-2704174442
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First off, thanks for your blog post (and your previous one!). I can't say I agree with everything in it, but it was a good read during lunch and it makes me happy to see discussions about this kind of stuff. Keep it up, it's awesome :)

I see a few issues here though:

- This implementation is limited to just `xz`
  - At the very least, verifying the output between two sources should work across multiple packages. I don't think it's worth only implementing here since `xz` just so happens to be the package that was compromised (somewhat) recently; this could happen to anything in the stdenv (or Nixpkgs), and should thus be re-usable
  - [The previous work](https://github.com/NixOS/nixpkgs/pull/300542) you linked in your post had a much better approach in this aspect

- This is built on the assumption that differing binaries from differing sources is a problem
  - In the case of `xz`, the maintainer provided tarball and auto generated one should *currently* result in the same binary, but this may not be true forever, malicious intent or not
  - Again, as mentioned in your post, some maintainers do regularly prefer to generate their own tarballs -- like [curl for example](https://mastodon.social/@bagder/112181123475212554). These tarballs may have completely different (non-malicious) files from the auto-generated equivalent, and differing outputs should regularly be expected

- This can block channels for benign differences
  - Again, different sources may produce different outputs for totally innocent reasons. Blocking a channel over this doesn't make much sense IMO
  - Reproducibility problems in the base package may also exist, triggering the above
  - There's no way to "allow" certain differences between the binaries in these cases (sorta like how we can skip some tests in actual packages)

- This assumes trust in auto-generated artifacts that could still be manipulated by bad actors
  - From how I see it, the threat model of this solution is to protect against compromised maintainers with release perms
  - In this situation, how can we guarantee that something malicious wasn't checked into the upstream Git repository and is now present in the generated tarball? What if only some parts of a malicious payload are in the Git repo, and the restare put into the maintainer-provided one as to attract less attention in the source and binary diffs?
  - This is far from impossible too, with [university students being able to get hypocrite commits through even Linux kernel review](https://www.theverge.com/2021/4/30/22410164/linux-kernel-university-of-minnesota-banned-open-source). One could only imagine this type of attack from actors trying to cause *real* harm
  - Generally, I feel this approach is specifically targeting the xz situation rather than trying to deal with the broader potential of malicious/compromised maintainers. It could help in some scenarios still, but I don't think it would really "catch" much unless the same exact situation happened again (unlikely)

- This isn't the only solution
  - From your post (last time I swear!), you mention two solutions in better trusting these kinds of sources: the implementation here, and comparing the sources directly
  - Naturally, inspecting source code differences is (almost always) much more reliable than diffing binaries directly. Malicious code being injected into a function for example is much easier to find when comparing your source compared to attempting to decompile the binary -- new symbols being introduced isn't the only attack vector after all
  - There are some tradeoffs of course, like source diffing being harder to automate and Nixpkgs maybe not being the best place for this kind of thing, but I would prefer it to many potential false positives and (manual) binary diffing in general. It could also be applied to the ecosystem at large rather than keeping it psuedo-exclusive here in Nixpkgs -- maybe something like Google's oss-fuzz?

***TL;DR***: I don't think this is the best approach to take, as it's quite specific to xz and it's past "situation" in both the current implementation, and a bit in concept

Trying to track potential compromises like this may also be better off in the wider ecosystem, as it's much larger than any one repository and would probably benefit a lot from more focused attention
