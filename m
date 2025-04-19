From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.systems: deprecate `==` comparison between elaborated platforms
Date: Sat, 19 Apr 2025 13:04:01 +0000
Message-ID: <380005.c2816699658@nixpkgs.nixlore.dev>
In-Reply-To: <380005@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005#issuecomment-2816699658
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for taking so long to get around to this.

My tl;dr take:

* It’s unfortunate that Nix `==` behaves so incoherently for equality on objects‐with‐methods like this. The hack to cause a warning or error is cool, but short‐circuiting means it will never catch things reliably. That makes me inclined to approaches that separate out data and functions where possible, as sad a limitation as that is.

* I also think it’s valuable to be able to serialize platform definitions to JSON, etc.

* However, you’re the ones who have put a ton of work into cleaning this stuff up, and I don’t know if there’s any easy way to get the desired behaviour with my preferred approach, so I don’t want my cheap takes to override your hard work; this is just my 2¢.

* In the long run, I quite strongly believe that we should separate out *inputs* to platform elaboration from *outputs*. Currently we have one monolithic structure that gets “mutated” with outputs, and some things you specify on input get ignored, some produce incoherent combinations, and so on. It seems to me that we need separate types and interfaces for *things you can use to specify a platform to Nixpkgs* and *computed values Nixpkgs derives from a platform specification*. There will be overlap, of course, but to me this lack of separation is the root cause of all the problems we’ve had around this. I believe addressing this would probably allow us to have a plain‐old‐data approach while being able to adjust platform configurations by modifying the inputs rather than the outputs.

* Honestly I’m not sure how much actually comparing platforms for exact equality makes sense as an operation in general…
