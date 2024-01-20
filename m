From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea: 1.21.3 -> 1.21.4
Date: Sat, 20 Jan 2024 10:41:17 +0000
Message-ID: <281543.c1902061791@nixpkgs.nixlore.dev>
In-Reply-To: <281543@nixpkgs.nixlore.dev>
References: <281543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281543#issuecomment-1902061791
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The cloudflare bump in this release was counted as a security flag due to the dep having a CVE. This is because regardless of whether it applies to Gitea or not, it pops on security scanners as they don't have the entire context, and so it's our way of telling people who come to us that we've dealt with it.

Yeah, that's alright and I'm not criticizing the change itself.
What I was interested in was if we need to take action here, i.e. backport the change to 1.20 we have on 23.11.

> Gitea doesn't use semver, so 1.20 -> 1.21 is a "major release" and can potentially include breaking changes.

I'm aware of that. What's relevant for me as distro maintainer here is that minor version bump for gitea is basically a major release and thus not eligible for a backport - though I understand semver mostly as tool for libraries since API changes are usually not what I'm concerned about on applications, so don't get me wrong, I'm not questioning that decision anyways.

> Previously, in Nixpkgs, we took the patches from the PR and applied them to the older version for backporting. It's harder to do if the go.mod gets modified, but it's still possible.

Yep, but given that gitea doesn't seem affected I don't consider that necessary so far.

> For 1.21.3, we (Gitea) cut a matching 1.20 release due to the security issue present in that, but usually, once we release a new major version, the previous is counted as EOL. We are working towards changing this with an LTS version (likely will be the 1.22 release if all goes well) so that OSes don't need to backport patches themselves.

Yeah, I think I heard of that a while ago, but great to hear that plans are getting more concrete!

Anyways, I'll merge now, there's nothing wrong with the change itself.
