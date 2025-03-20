From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2025-01-25 -> nightly-2025-03-28
Date: Thu, 20 Mar 2025 08:14:51 +0000
Message-ID: <384323.c2739530635@nixpkgs.nixlore.dev>
In-Reply-To: <384323@nixpkgs.nixlore.dev>
References: <384323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384323#issuecomment-2739530635
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue you're running into here is that the `versionCheckHook` is looking for the `$version` which is now prefixed with `0-`. Unfortunately like with the update script, this is another bit of Nixpkgs infrastructure that is not actually able to deal with the nomenclature for unstable package versions, which is unfortunate.

So basically, you probably just want to remove all of the `versionCheckHook` stuff, as in [this diff](https://github.com/NixOS/nixpkgs/pull/384323#pullrequestreview-2700125444). It'll have to be re-added some other time.
