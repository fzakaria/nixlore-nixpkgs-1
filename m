From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell-modules: keep things sorted
Date: Sun, 04 May 2025 12:05:14 +0000
Message-ID: <401492.c2849179311@nixpkgs.nixlore.dev>
In-Reply-To: <401492@nixpkgs.nixlore.dev>
References: <401492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401492#issuecomment-2849179311
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, fair enough. Cool.

I am on-the-fence regarding sorting configuration-common.nix.

Pro:

* reduced conceptual overload, especially when new to the file
* slightly easier navigation (nearly moot point in the face of control+f
* sorting might sometimes lead you to find neighboring relevant overrides. First you detect whether there already is an override (which is nearly useless because you will get a nix error, second you find similar named packages, especially versioned overrides for the same package. The last one is the biggest win in my opinion.
* enforced sorting avoids merge conflicts caused by people not respecting the random spot rule.

Con:

* commenting the random approach is easy
* sorting errors increase CI roundtrips

I have really no strong opinion. I like the last two pro arguments, but in the end I fear it is just more bureaucracy.
