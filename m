From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jq: CVE-2024-53427 & CVE-2025-48060
Date: Thu, 29 May 2025 21:00:19 +0000
Message-ID: <411881.c2920573395@nixpkgs.nixlore.dev>
In-Reply-To: <411881@nixpkgs.nixlore.dev>
References: <411881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411881#issuecomment-2920573395
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We discussed this particular issue on matrix a bit. With jq upstream releasing quite slowly, one possible suggestion might be to not just cherry-pick the security fixes, but instead run a `-unstable` version and use `unstableGitUpdater`.

While this might be the best solution for the unstable branch, though i am not quite sure for the stable branches (24.11, 25.05). When i last looked there was a difference of at least 149 commits. Since the next release is 1.8 we may expect breaking changes.

> It was also suggested to try and migrate `jq` usage to more maintained tools in less unsafe languages, such as the `yq-go` tool. While none of those replacements are fully drop-in for `jq`, migrating for internal tooling such as update scripts might be possible.

I might agree with this. There seem to be 2 rewrites that are currently plausible https://github.com/itchyny/gojq, https://github.com/01mf02/jaq. Both seem to be of similar maturity. (Maybe a not that correct. The go rewrite seems to be much older ~6 years, though seems to receive less attention on a per year basis than the rust rewrite ~3 years. This might just be due to the rust rewrite craze but both projects would need to be evaluated closer.)
We might want to start with the parts of the infra that wouldn't trigger a catastrophic mass-rebuild

> However, `jq` is part of the bootstrap chain on darwin, which makes any change to its derivation quite expensive.

Yes, but since we are dealing with multiple high severity vulns, we might just have to bite the bullet.
