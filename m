From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage Cannot Append to Environment Variables
Date: Wed, 17 Jul 2024 18:56:58 +0000
Message-ID: <277750.c2234030235@nixpkgs.nixlore.dev>
In-Reply-To: <277750@nixpkgs.nixlore.dev>
References: <277750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277750#issuecomment-2234030235
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `${PATH}` Does not resolve to the previous path, but instead to literal `${PATH}`

Expecting `${PATH}` to be expanded implies you're expecting the value of these strings to be interpreted by a shell. But they're not. They're literal strings. Implementing *any* form of variable expansion in these strings would mean that to include arbitrary string content in these would require some form of escaping mechanism. In short, it's a minefield, and Dockerfiles doing this is a perfect example of some of their extremely problematic design choices.

Of course, it would indeed be very useful to be able to reference env vars from a non-nix base layer, and the technique suggested by @the-sun-will-rise-tomorrow is probably the right way to go about it. Sure, we shouldn't expect every user of `dockerTools` to cobble together the skopeo/jq trickery themselves - perhaps we should consider providing something like `getEnvFromImage` in `dockerTools`?
