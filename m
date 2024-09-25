From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: add support for Darwin
Date: Wed, 25 Sep 2024 14:27:43 +0000
Message-ID: <344391.c2374252902@nixpkgs.nixlore.dev>
In-Reply-To: <344391@nixpkgs.nixlore.dev>
References: <344391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344391#issuecomment-2374252902
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll need to condition the passthru.tests so they don't attempt to run on darwin.

I don't think anybody else is using kanidm on darwin. As you can see, at least one maintainer has removed themselves from this review. 

Personally, I won't be testing or verifying on darwin, and in general won't want to wait the extra time for the ofborg darwin builders to be free. It can add many hours or days to waiting, which I find unacceptable. Therefore, you'll want to verify this platform on your own if you care about it.

If you're only adding this for the client, perhaps consider scoping the darwin build down to just the client, to make this build smaller and quicker.
