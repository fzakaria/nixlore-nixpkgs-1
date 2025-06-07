From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql.withPackages.pg_config: fix paths
Date: Sat, 07 Jun 2025 21:24:55 +0000
Message-ID: <407920.r2907799898@nixpkgs.nixlore.dev>
In-Reply-To: <407920@nixpkgs.nixlore.dev>
References: <407920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407920#pullrequestreview-2907799898
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Implementation looks reasonable code-wise.

Do we know more about the potential blast-radius, i.e. other build-systems that fail funnily when getting a symlink instead of a directory from pg_config? Omnigres seems to be one instance already and I'm a little afraid that there are more (considering all the fun we had with pg_config in the past months).

And if that's the case I do wonder if two cmake flags aren't the cheaper and more sustainable option for us.

That also means, if omnigres is an outlier, I'm absolutely in favor.
