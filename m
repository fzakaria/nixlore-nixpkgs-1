From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Sun, 24 Mar 2024 22:05:43 +0000
Message-ID: <288841.c2016960407@nixpkgs.nixlore.dev>
In-Reply-To: <288841@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#issuecomment-2016960407
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so I realized that using `fetchzip` might not be the best idea, because of the issue I mentioned before, however I really did not want to use `unzip` by itself. Now I realized, that you can specify a `--registry=file:///...` parameter for `dub fetch`, which will try to get a `.zip` file from the given path and put the contents into `$DUB_HOME` for future use. I have gone ahead and did this, which is a big improvement IMO, but it only supports `.zip` files now. I might add back support for normal directories in another PR, but I think it's fine as it is now.
