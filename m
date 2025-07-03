From: "ak2k" <ak2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] litestream: fix CVE-2024-41254 by adding SSH host key verification
Date: Thu, 03 Jul 2025 12:34:56 +0000
Message-ID: <421926.c3032104006@nixpkgs.nixlore.dev>
In-Reply-To: <421926@nixpkgs.nixlore.dev>
References: <421926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421926#issuecomment-3032104006
X-GitHub-Login: ak2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You could've just `fetchpatch` the patch, it's only necessary to bring them in, when the source is unstable or when the package is used in bootstrapping the stdenv

Thank you for the review and suggestion. I would be happy to update if there's a better approach.

Would `fetchpatch` suit this instance, where the proposed [patch to be applied](https://github.com/NixOS/nixpkgs/pull/421926/files?file-filters%5B%5D=.patch&show-viewed-files=true) is only the CVE-remediation subset of the [upstream commit](https://github.com/benbjohnson/litestream/commit/f6c859061bfd7ccc2a21fcde3e9f0eb9ad98cd5e)?

As for why a subset, a minimal patch seemed preferable, not only because this is a CVE-focused PR, but also to make it easier to maintain the patch if needed. The referenced litestream commit is in a beta-release branch (not currently in litestream main), increasing the likelihood that minor litestream releases may be made that omit this change before a release is made that includes it.
