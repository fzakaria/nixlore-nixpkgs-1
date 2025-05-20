From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow customizing fetchurl hashedMirrors
Date: Tue, 20 May 2025 12:41:14 +0000
Message-ID: <409010.c2894259994@nixpkgs.nixlore.dev>
In-Reply-To: <409010@nixpkgs.nixlore.dev>
References: <409010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409010#issuecomment-2894259994
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would vaguely prefer to drop the whole mirrors machinery: they’re not very useful in a CDN‐oriented 2025 and it’s not just firewalls that cause issues, since sometimes mirrors lag behind or have other issues. Especially the `ftp://` and `http://` mirrors are no good to have. Besides which, the vast majority of users are just getting these FODs from the official cache and never touching the original sources anyway, so it doesn’t meaningfully decrease load on the origin servers.

How would you feel about just dropping the mirrors that have caused you issues? I think that for cases where there is one obvious primary mirror, especially one that doesn’t have an explicit warning against using it or that is behind a CDN or load‐balancing redirect, we should just list that mirror. Then when all of these entries have only one URL we can think about dropping the mechanism entirely. If you wanted to make that happen, that would be great, but otherwise maybe you can just drop specific problematic ones?
