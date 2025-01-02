From: "imrejonk" <imrejonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python312Packages.msgspec
Date: Thu, 02 Jan 2025 13:59:11 +0000
Message-ID: <369958.c2567817654@nixpkgs.nixlore.dev>
In-Reply-To: <369958@nixpkgs.nixlore.dev>
References: <369958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369958#issuecomment-2567817654
X-GitHub-Login: imrejonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aucub yes, I think you're onto something. As the comment above the `$Format:` lines says, these variables get expanded during a git archive operation. I'm quite sure that GitHub performs the git archive operation on-demand whenever someone downloads a repository tarball. I suspect that something has caused these variable expansion operations to return different results, causing the different SRI hashes we're seeing. Maybe GitHub applies some (short-time) caching, but I'm certain that you and I got different tarballs as the ones in use by Hydra and @fabaff. In other words, I believe that Hydra and @fabaff cache their msgspec tarballs much longer than GitHub does.

I was looking for old copies of the 0.18.6 tarball to compare with. The Debian snapshot server graciously keeps old versions of msgspec 0.18.6 source tarballs online. Note that they have **two** versions in their snapshot archive:

[`python-msgspec_0.18.6.orig.tar.gz`](https://snapshot.debian.org/archive/debian/20240723T203214Z/pool/main/p/python-msgspec/python-msgspec_0.18.6.orig.tar.gz)
(SRI hash: `sha256-6G0TY74pIkvPzaU9GmmYMS3m+m+Vz11nabH2N8NB1FU=`)
[`python-msgspec_0.18.6+1.orig.tar.gz`](https://snapshot.debian.org/archive/debian/20240808T091320Z/pool/main/p/python-msgspec/python-msgspec_0.18.6%2B1.orig.tar.gz)
(SRI hash:`sha256-pFAlGURoBN6Ai8oFPPR5o3WmlZipnefGJmTUZVva8BA=`, which is the same as the hash I witnessed)

@fabaff (and apparently, also Hydra) witness this hash: `sha256-xqtV60saQNINPMpOnZRSDnicedPSPBUQwPSE5zJGrTo=
`

That means that there are at least **three** source archives out there that can be referred to as "msgspec version 0.18.6" :frowning_face:

Debian's `python-msgspec_0.18.6+1.orig.tar.gz` tarball is exactly the same as the tarball I downloaded from GitHub. Their older, `python-msgspec_0.18.6.orig.tar.gz` tarball looks like a distribution tarball (built by setup.py sdist), which excludes things like tests and documentation. One notable difference in _version.py is the date format: `2024-01-21T21:57:36-0600` in the distribution tarball and `2024-01-21 21:57:36 -0600` in the git archive tarball. I wonder if different date formatting could be the culprit here.

@fabaff is there any way you could share your copy of msgspec-0.18.6.tar.gz with us, or at least the _version.py file?
