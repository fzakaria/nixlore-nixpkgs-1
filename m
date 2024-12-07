From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: re-implement compare in nix
Date: Sat, 07 Dec 2024 23:02:06 +0000
Message-ID: <362844.c2525336381@nixpkgs.nixlore.dev>
In-Reply-To: <362844@nixpkgs.nixlore.dev>
References: <362844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362844#issuecomment-2525336381
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is up to the CI team tho I get the impression that a nix implementation is preferred.

Definitely.



> I find duckdb is pretty handy to query json files but am not sure how others feel about sql.

Your implementation looks very nice indeed ! I am not too familiar with SQL and would be unable to maintain it. However if it does the job and is preferred by the CI team, I would be fine with it of course.


> did you mean `#rebuilds = |added| + |changed|`?

Yes. I have corrected my previous message, thanks.

> this double counts as there are some attributes which map to the same path. eg: `llvm_19` `llvmPackages_19.llvm` and `llvmPackages_19.libllvm` are all the same package and should only be counted as 1 rebuild but I believe that this PR will count it as 3.

Very true. Now I understand your many-to-one point. I think that the current implem also suffers from this issue. I don't know how crucial it is though. Of course, having an accurate solution would be better though.
