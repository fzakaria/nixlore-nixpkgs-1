From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz-after-bootstrap: init at & 5.6.4 add to release blockers
Date: Thu, 20 Mar 2025 22:14:09 +0000
Message-ID: <391569.c2741783923@nixpkgs.nixlore.dev>
In-Reply-To: <391569@nixpkgs.nixlore.dev>
References: <391569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391569#issuecomment-2741783923
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> First off, thanks for your blog post (and your previous one!). I can't say I agree with everything in it, but it was a good read during lunch and it makes me happy to see discussions about this kind of stuff. Keep it up, it's awesome :)

Thank you!

> - This implementation is limited to just `xz`

That's true! It's an example though. I suggest doing this kind of thing for every package in the bootstrap that is built from untrusted tarballs. However, I didn't find a less "manual" way to implement this. With the number of packages that could be targetted, the effort may stay limited though. 


> - This is built on the assumption that differing binaries from differing sources is a problem
>   - In the case of `xz`, the maintainer provided tarball and auto generated one should *currently* result in the same binary, but this may not be true forever, malicious intent or not
> 
>   - Again, as mentioned in your post, some maintainers do regularly prefer to generate their own tarballs -- like [curl for example](https://mastodon.social/@bagder/112181123475212554). These tarballs may have completely different (non-malicious) files from the auto-generated equivalent, and differing outputs should regularly be expected

Why would differing outputs should be expected? Can you provide examples? Indeed this is built on the assumption that if the two artifacts differ then we must have built from two sources that are not semantically identical, so not semantically identical to building from source and that is probably something to look at. I don't think you have explained why this assumption is not sane.


> - This can block channels for benign differences

Maybe a release blocker is not the best tool for the job. I can see this breaking and being a false positive at the very least if the software becomes non reproducible. 
Unfortunately, in nixpkgs we don't have anything that triggers a red alarm if it starts failing appart for release blockers.


>   - Reproducibility problems in the base package may also exist, triggering the above

Indeed, this also should only be active on packages that build reproducibly.


>   - There's no way to "allow" certain differences between the binaries in these cases (sorta like how we can skip some tests in actual packages)

There is no such thing as a "innocuous" difference between two artifacts. Reasonning on the behavioral differences between two executables is something extremely difficult. That is the reason behind the [reproducible-builds project](https://reproducible-builds.org)  


>   - In this situation, how can we guarantee that something malicious wasn't checked into the upstream Git repository and is now present in the generated tarball? What if only some parts of a malicious payload are in the Git repo, and the restare put into the maintainer-provided one as to attract less attention in the source and binary diffs?

This is not about providing a magical solution to all supply chain security issues, this is about provided a mitigation to attacks using malicious tarballs. 

> - This isn't the only solution
> 
>   - From your post (last time I swear!), you mention two solutions in better trusting these kinds of sources: the implementation here, and comparing the sources directly
> 
>   - Naturally, inspecting source code differences is (almost always) much more reliable than diffing binaries directly. Malicious code being injected into a function for example is much easier to find when comparing your source compared to attempting to decompile the binary -- new symbols being introduced isn't the only attack vector after all

I disagree, as Daniel Stenberg explains, it is often the case that the content differ between the source code and the release tarball. On the other hand, if the software is reproducible and the release tarball doesn't contain anything that could influence the build process, both artifacts should be identical.
