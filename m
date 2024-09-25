From: "humemm" <humemm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] playwright-test 1.47.0 -> 1.47.2 plus update script
Date: Wed, 25 Sep 2024 19:18:29 +0000
Message-ID: <343383.c2375022609@nixpkgs.nixlore.dev>
In-Reply-To: <343383@nixpkgs.nixlore.dev>
References: <343383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343383#issuecomment-2375022609
X-GitHub-Login: humemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For reference here's a list of PRs https://github.com/microsoft/playwright-python/pulls?q=roll where playwright version updated in python module. Minor version updates such as 1.46 -> 1.47 usually have quite significant changes, while patch versions usually updated without any changes, thus we should stick with the same minor version in both packages.

@kalekseev I'm really not following and I'm kind of confused. I think we should decouple the main playwright from playwright-python to ensure that we get timely updates. As I pointed out playwright introduced some pretty significant regressions in 1.47.0 that were addressed in 1.47.2. It's been almost 3 weeks since that regression was released. I personally don't use playwright-python so I don't understand why we need to be on the same minor version and wait for playwright-python to catch up? Also minor versions do not include breaking changes and since playwright-python is just an API wrapper theoretically and practically (I tested it) it should continue to work even if python version is on 1.46.0  and the main package has moved up to 1.47.0  or any minor version for that matter. Even if it didn't work and the main package has a breaking 2.0 release I don't see why we wouldn't try to figure out a way to have the two be independent? 

Is there a way to override the driver version in the installation step of playwright-python, maybe via a patch of some sort? 

I'm sure there's some level of naivete caused by my lack of deep understanding of nixpkgs. However my software engineering spider sense tells me that there should be a way to get the best of all worlds and that there's no need to compromise here. This is a fundamental part of wrangling dependencies in any complex software system and I'm sure nix should be able to accommodate it. I'm asking for some guidance and I'm offering help to get to that place.
