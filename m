From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud*: build from source
Date: Thu, 08 May 2025 06:13:01 +0000
Message-ID: <354035.c2861892965@nixpkgs.nixlore.dev>
In-Reply-To: <354035@nixpkgs.nixlore.dev>
References: <354035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354035#issuecomment-2861892965
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you elaborate on what you mean with mostly?

The release process calls https://github.com/nextcloud/server/blob/master/core/Command/Integrity/SignCore.php and since those are *private* keys we will never be able to replicate the signature as in the release archive.

>  Not sure, but my gut feeling is that if this drifts apart, that's potentially a bug, no?

Yes, but it could result in quite fatal ones. For example if a new app is added an shipped, but we don't notice it and something important relies on it, then we might break instances completely. I agree it's "just" a bug, but nevertheless something to consider.

The release script is not public and I'm not sure if it is possible to fully understand everything it does without seeing it yourself. Maybe comparing the archive and the derivation is easy enough to eventually figure out everything that has to be done in the derivation, but that will be annoying work.
