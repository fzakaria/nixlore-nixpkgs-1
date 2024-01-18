From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.21.3 -> 1.21.4
Date: Thu, 18 Jan 2024 20:24:25 +0000
Message-ID: <281543.c1899152901@nixpkgs.nixlore.dev>
In-Reply-To: <281543@nixpkgs.nixlore.dev>
References: <281543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281543#issuecomment-1899152901
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 thanks for this review, I'll go through and respond

> I'm not really sure if gitea flags everything touching the security-relevant parts of the software as security-related in their release notes.

The cloudflare bump in this release was counted as a security flag due to the dep having a CVE. This is because regardless of whether it applies to Gitea or not, it pops on security scanners as they don't have the entire context, and so it's our way of telling people who come to us that we've dealt with it.

> That said, IIRC each minor upgrade of gitea isn't so minor after all and either breaks e.g. the API or does some non-trivial DB migrations which is why the minor isn't touched mostly because people have reservations about that.

Gitea doesn't use semver, so 1.20 -> 1.21 is a "major release" and can potentially include breaking changes. One of the reasons for this is SIV in go, where bumping from 1 -> 2 means rewriting the imports in every single file to bump the version. Many projects do, but for us, as we handle ~400+ PRs merged a month, we can run into merge conflicts with open PRs, and it creates a poor experience for contributors if they have to constantly resolve git conflicts.

> If my analysis turns out to be wrong or a vulnerability is fixed in the future w/o a backport to the previous minor upstream, then the only way forward is marking gitea on stable as insecure unless we can agree on making an exception for gitea the same way it's the case for e.g. matrix-synapse where we also unconditionally backport updates.

> then the only way forward is marking gitea on stable as insecure

Previously, in Nixpkgs, we took the patches from the PR and applied them to the older version for backporting. It's harder to do if the go.mod gets modified, but it's still possible.

For 1.21.3, we (Gitea) cut a matching 1.20 release due to the security issue present in that, but usually, once we release a new major version, the previous is counted as EOL. We are working towards changing this with an LTS version (likely will be the 1.22 release if all goes well) so that OSes don't need to backport patches themselves.
