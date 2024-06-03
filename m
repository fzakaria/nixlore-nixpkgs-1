From: "viserctul" <viserctul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yazi: fix plugins and flavors config
Date: Mon, 03 Jun 2024 07:47:56 +0000
Message-ID: <316794.c2144503736@nixpkgs.nixlore.dev>
In-Reply-To: <316794@nixpkgs.nixlore.dev>
References: <316794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316794#issuecomment-2144503736
X-GitHub-Login: viserctul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that when evaluated ```concatMapStringsSep``` was called with too few arguments and the build would crash because of failing to convert a function to a string. Most likely this was simply a typo, but because with the default arguments that part of code was skipped, the issue went unnoticed.
