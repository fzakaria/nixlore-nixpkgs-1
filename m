From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoPatchelfHook: add keep_libc flag
Date: Wed, 14 Aug 2024 06:37:42 +0000
Message-ID: <332617.c2287965631@nixpkgs.nixlore.dev>
In-Reply-To: <332617@nixpkgs.nixlore.dev>
References: <332617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332617#issuecomment-2287965631
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@squalus Well, originally, that comment was written to have one numbered bullet point for each of the conditions; the idea being to explain step by step what the loop is doing. So I would have preferred adding another bullet point and clarifying why each of the two libc steps is where it is in the process. Maybe something more like this?

```
            # 1. If a candidate is an absolute path, it is already a
            #    valid dependency if that path exists, and nothing needs
            #    to be done. It should be an error if that path does not exist.
            # 2. If a candidate is found within libc, it should be dropped
            #    and resolved automatically by the dynamic linker, unless
            #    keep_libc is enabled.
            # 3. If a candidate is found in our library dependencies, that
            #    dependency should be added to rpath.
            # 4. If all of the above fail, libc dependencies should still be
            #    considered found. This is in contrast to step 2, because
            #    enabling keep_libc should allow libc to be found in step 3
            #    if possible to preserve its presence in rpath.
```

I dunno. Your call. Whatever you're most happy with is good with me. Just wanted to offer an explanation for why the bullet points were listed that way.
