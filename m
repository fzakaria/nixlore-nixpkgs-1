From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Mon, 24 Jun 2024 12:14:08 +0000
Message-ID: <299309.c2186437499@nixpkgs.nixlore.dev>
In-Reply-To: <299309@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#issuecomment-2186437499
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I managed to get everything running with this PR now, but I feel like the assertion doesn't cut it. To summarize:

- Using `address` also precludes using `path`: This should be added to the assertion / warning logic
- Doing an assertion precludes using the still valid (if deprecated) options: I recommend downgrading to a warning, or removing the check outright (since we won't be validating all the authelia options anyway)
