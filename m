From: "hekazu" <hekazu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmc-cli: fix tests with Darwin sandbox
Date: Sun, 13 Jul 2025 10:14:08 +0000
Message-ID: <424389.c3066868732@nixpkgs.nixlore.dev>
In-Reply-To: <424389@nixpkgs.nixlore.dev>
References: <424389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424389#issuecomment-3066868732
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests being skipped on this PR look to be the same tests that required making the home directory of the tests writable in my original implementation. It makes me wonder if the `writableTmpDirAsHomeHook` has some functionality issues when it comes to darwin sandbox, or if this is just a coincidence. Could be worth investigating doing this by setting the home directory in the configure phase with a raw environment variable, see if it produces different results. Of course, since this has been merged already, I suppose it is lower priority.
