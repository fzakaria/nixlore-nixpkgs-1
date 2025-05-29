From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jq: CVE-2024-53427 & CVE-2025-48060
Date: Thu, 29 May 2025 20:28:24 +0000
Message-ID: <411881.c2920504928@nixpkgs.nixlore.dev>
In-Reply-To: <411881@nixpkgs.nixlore.dev>
References: <411881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411881#issuecomment-2920504928
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We discussed this particular issue on matrix a bit.
With jq upstream releasing quite slowly, one possible suggestion might be to not just cherry-pick the security fixes, but instead run a `-unstable` version and use `unstableGitUpdater`.

It was also suggested to try and migrate `jq` usage to more maintained tools in less unsafe languages, such as the `yq-go` tool. While none of those replacements are fully drop-in for `jq`, migrating for internal tooling such as update scripts might be possible.

However, `jq` is part of the bootstrap chain on darwin, which makes any change to its derivation quite expensive.
