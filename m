From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: use fetchYarnBerryDeps
Date: Mon, 28 Apr 2025 11:51:22 +0000
Message-ID: <401777.c2834993937@nixpkgs.nixlore.dev>
In-Reply-To: <401777@nixpkgs.nixlore.dev>
References: <401777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401777#issuecomment-2834993937
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, except:
1. The hash printed by `yarn-berry-fetcher prefetch` is already in SRI format, no need to convert it
2. The sed expression might fail because SRI hashes contain "/" which is also used as separator here
3. The package containing the `yarn-berry-fetcher` command is `yarn-berry_4.yarn-berry-fetcher`
