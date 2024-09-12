From: "zilti" <zilti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Chicken: fix env vars
Date: Thu, 12 Sep 2024 07:36:03 +0000
Message-ID: <341237.c2345488918@nixpkgs.nixlore.dev>
In-Reply-To: <341237@nixpkgs.nixlore.dev>
References: <341237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341237#issuecomment-2345488918
X-GitHub-Login: zilti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More than one thing is broken really, but the main thing is: when you want to use `chicken-install`, you have to set `CHICKEN_REPOSITORY_PATH` and `CHICKEN_INSTALL_REPOSITORY`. Doing the former currently overrides the repository path completely, which means Chicken won't find its internal libraries anymore. So manually installing an egg and trying to use it will currently break Chicken. This patch ensures that Chicken will always also have its original `CHICKEN_REPOSITORY_PATH`, making it work again.
