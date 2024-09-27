From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix Python venv creation
Date: Fri, 27 Sep 2024 16:24:13 +0000
Message-ID: <326094.c2379648813@nixpkgs.nixlore.dev>
In-Reply-To: <326094@nixpkgs.nixlore.dev>
References: <326094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326094#issuecomment-2379648813
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vlaci my understanding is that the hardened `sed` expression I suggested is still a suboptimal solution, and the proper solution should avoid [adding those magic lines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/wrap-python.nix) in the first place. I'd recommend you to try contacting @cwp directly about this, since they previously mentioned that they have an idea about how to best implement this.

But I am totally in agreement with you, that fixing this issue is a pain due to the need to rebuild python itself and everything python-related from source. Also, the fact that the previous PR was reverted due to regressions indicates that python packages might not have sufficient integration tests, so it's borderline impossible to get this right without breaking things.
