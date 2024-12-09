From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replaceVarsWith: init
Date: Mon, 09 Dec 2024 18:27:09 +0000
Message-ID: <360771.c2529025925@nixpkgs.nixlore.dev>
In-Reply-To: <360771@nixpkgs.nixlore.dev>
References: <360771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360771#issuecomment-2529025925
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's sort of fundamentally odd to me for a `With` variant to have anything other than one attrset as its input.

Hm. For me it's the opposite. For example, compare `zipAttrsWith` and `zipAttrs`. The latter is a specialized / partially applied variant of the former. We do the same here.

Now the question whether partial applications is any useful in this case... probably not.

I also found another example: `cleanSource` and `cleanSourceWith`. This seems to be much more like what you have in mind.
