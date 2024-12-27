From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.debugpy after #365740
Date: Fri, 27 Dec 2024 20:50:03 +0000
Message-ID: <368636.c2564023448@nixpkgs.nixlore.dev>
In-Reply-To: <368636@nixpkgs.nixlore.dev>
References: <368636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368636#issuecomment-2564023448
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @spiage!

Looks like I originally grabbed the source while 1.8.11 was still the HEAD commit :melting_face:
```diff
diff -r /nix/store/zg3sg435gawa050z8pr2l3k8y0sdacni-source/src/debugpy/_version.py /nix/store/c78m61nhd2whyby19jgcag6wfalmji5a-source/src/debugpy/_version.py
28c28
<     git_refnames = " (HEAD -> main, tag: v1.8.11)"
---
>     git_refnames = " (tag: v1.8.11)"
```
`git_refnames` is dynamically set with [.gitattributes](https://github.com/microsoft/debugpy/blob/main/.gitattributes)
