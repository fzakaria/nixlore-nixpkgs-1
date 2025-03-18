From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.langchain*: fix automatic updates
Date: Tue, 18 Mar 2025 21:20:46 +0000
Message-ID: <390196.c2734758455@nixpkgs.nixlore.dev>
In-Reply-To: <390196@nixpkgs.nixlore.dev>
References: <390196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390196#issuecomment-2734758455
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a reproducible test case for the bad updates and verified this fix works.

Assume `langchain` updates `langchain-core` and `langchain-openai` in that order such that `langchain-core` is the newest. Before (without package-specific version regexes), the common update would have searched for the latest tag and updated both packages to `langchain-core`. With the version regex set, the common update script grabs the latest tag from a filtered set.

One more fix to do: I need to relax the dependency on `langchain-core` as every component depends *exactly* on the latest core whether necessary or not.
