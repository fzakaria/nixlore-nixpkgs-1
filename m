From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] parallel-full: fix missing files
Date: Sat, 04 May 2024 12:19:06 +0000
Message-ID: <304018.c2094144334@nixpkgs.nixlore.dev>
In-Reply-To: <304018@nixpkgs.nixlore.dev>
References: <304018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304018#issuecomment-2094144334
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomberek Fixed. The problem was what pbsds pointed out: `parallel.out` was being `ln -s`ed in the `postBuild`, but because `symlinkJoin` already created `$out`, it created a link *within* `$out` rather than *at* it. I also added `--no-target-directory` to make `ln` fail in this case to make the intent more clear.

I’ve also rebased.
