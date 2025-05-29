From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jq: CVE-2024-53427 & CVE-2025-48060
Date: Thu, 29 May 2025 23:07:59 +0000
Message-ID: <411881.c2920778242@nixpkgs.nixlore.dev>
In-Reply-To: <411881@nixpkgs.nixlore.dev>
References: <411881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411881#issuecomment-2920778242
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i dont think it is necessary to replace jq completely, however it makes sense to apply the patches (once available) and backport them as well.

That wasn't really what was discussed, this is more about replacing it in the tooling for internal infra and build tooling in nixos. 
Backports will need to happen regardless due to its popularity. 

> just moving to another tool is not the way to go IMHO and comes with other issues, for example: what will happen once the other tools get unmaintained as they are supported by 1-2 persons? issues will get fixed, its just about that they don't want to release right now (which i dont understand). There are so many examples where people do `curl mysite.com/json | jq ....`

Fair, but it's not really just about the maintainership. Due to the project being written in c, it's practically given that vulnerabilities abusing memory mismanagement will crop up. That's why the project would technically need a pretty active maintainer base and rapid patch version itteration to stay secure. They aren't even considering releasing a patch version.

On the other hand, languages like go and rust are considered memory safe. That tends to make memory mismanagement almost impossible in an exploitable way. That also means that most vuls simply don't happen. So we can assume that such rewrites are categorically safer as long as they have reached a certain maturity. That also means that the maintenance burden would be reduced regarding vulnerabilities. 

As much as I love c, I would consider it suboptimal for the use case of jq. Especially because it is used to parse potentially malicious attacker controlled data. 

This is a change that needs to happen some day, we are simply accelerating it a bit. 
> 
> [GHSA-8mxc-vqrq-gcm8](https://github.com/advisories/GHSA-8mxc-vqrq-gcm8) / Feb 26 [jqlang/jq@a09a4df](https://github.com/jqlang/jq/commit/a09a4dfd55e6c24d04b35062ccfe4509748b1dd3) / Mar 4
