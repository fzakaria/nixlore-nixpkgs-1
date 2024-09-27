From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] playwright-test 1.47.0 -> 1.47.2 plus update script
Date: Fri, 27 Sep 2024 18:41:29 +0000
Message-ID: <343383.c2379857548@nixpkgs.nixlore.dev>
In-Reply-To: <343383@nixpkgs.nixlore.dev>
References: <343383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343383#issuecomment-2379857548
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @humemm the change doesn't handle a situation when playwright has new minor version in latest release, eg. python module uses driver version 1.47.0 and latest playwright is version 1.48.0, in this case the script must update playwright to 1.47.2 not 1.48.0
> 
> @kalekseev on this point I'm not sure if you saw my comment above. I tested this scenario by moving playwright-python back to 1.46.0 and keeping playwright on 1.47.2 and it worked just fine. I know you mentioned that there were a lot of new features introduced in 1.47.0 for python but the API is backwards compatible for minor versions. I just don't see a reason to complicate the logic in the update script and potentially introduce bugs for a problem that doesn't exist. As you mentioned in your comment earlier in addition to that Microsoft coordinates those larger releases so I don't think we risk running into a problem.

@humemm check this prs https://github.com/microsoft/playwright-python/pulls?q=roll they are prs with playwright version update in python-playwright, if you check minor versions updates you can easily see non trivial api changes. Considering that python package usually released within several days of playwright minor release we should stay on the same minor version in nixpkgs.
