From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aseprite: 1.3.6 -> 1.3.7
Date: Thu, 13 Jun 2024 08:40:35 +0000
Message-ID: <317258.c2165012585@nixpkgs.nixlore.dev>
In-Reply-To: <317258@nixpkgs.nixlore.dev>
References: <317258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317258#issuecomment-2165012585
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I actually made most of those changes at first but didn't want to produce a huge diff. But if I have your OK for it then I'll move forward with those. 

Please go ahead with changes I listed. Such as, ordering by phases order is the usual way to organize the derivation.

> Also, it seems that aseprite's `skia` isn't in the binary cache, is it? If so, what'd be the best way to enable caching for it? Make it a separate package?

Packages from top-level are cached by default. Likely Skia needs to be packaged in separate (and shared by many packages). Several packages/applications use Skia, but it seems, each one uses it's own skia version. I lack context to know why this needs to be like that and can't be packaged globally. You can sort the Skia issue later if you wish.
