From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Fri, 20 Jun 2025 23:27:01 +0000
Message-ID: <287923.c2993096822@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2993096822
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gonna be blunt, I can't see how this changes anything, is it anything more than a rename from optional to optionals?

`lib.optional` in the true case wraps the return value in a list, so if you accidentally provide a list in the second arg, it returns a list-in-a-list. Meanwhile `lib.optionals` returns whatever you give it (in the second arg) in the true case, even if that thing is not a list, but the false case always returns `[]`.
Essentially: `lib.optional condition x == lib.optionals condition [x]`, but `lib.optionals` can possibly return something that's not a list and cause a type error in your code, and `lib.optional` can also return a nested list if you try to provide more than one element and cause errors in a different manner.

IMO both functions suck due to lack of any type handling.

Objectively: there is no consensus in nixpkgs (both have thousands of uses) nor are there any guidelines deprecating either. Hence you are free to use either function as you see fit.
