From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx-lm: init at 0.26.0
Date: Sat, 19 Jul 2025 17:16:38 +0000
Message-ID: <424177.c3092463622@nixpkgs.nixlore.dev>
In-Reply-To: <424177@nixpkgs.nixlore.dev>
References: <424177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424177#issuecomment-3092463622
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am having the same errors and agree that it should be disabled

Can any of you point to the specific tests that are failing? ~~It's not reproducing here for any sandbox level {false,relaxed,true}. I saw it happen only once and never again.~~ I had to run `nix-collect-garbage` to clear out the built copies.

This error:
> requests.exceptions.ConnectionError: (MaxRetryError('HTTPSConnectionPool(host=\'huggingface.co\', port=443): Max retries exceeded with url: /api/models/mlx-community/Qwen1.5-0.5B-Chat-4bit/revision/main (**Caused by NameResolutionError**("<urllib3.connection.HTTPSConnection object at 0x10519e350>: Failed to resolve \'huggingface.co\' ([Errno 8] nodename nor servname provided, or not known)"))'), '(Request ID: 129c8f00-6194-4a89-9170-89268528a7ab)')

indicates a DNS issue.

~~P.S. Looks like we're not the only ones to encounter this: https://discuss.huggingface.co/t/persistent-dns-resolution-errors/153827/13~~

~~P.P.S. Huggingface appears to have been up all that time. Could it have been your DNS?  (I recently had to switch off AT&T's DNS to Google @ 8.8.8.{4,8}) https://www.isitdownrightnow.com/huggingface.co.html~~
