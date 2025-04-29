From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.systems: deprecate `==` comparison between elaborated platforms
Date: Tue, 29 Apr 2025 20:08:57 +0000
Message-ID: <380005.c2840120161@nixpkgs.nixlore.dev>
In-Reply-To: <380005@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005#issuecomment-2840120161
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit




> Sorry for taking so long to get around to this.

> I don’t want my cheap takes to override your hard work; this is just my 2¢.

I for one value your input! :heart: 

---

> * It’s unfortunate that Nix `==` behaves so incoherently for equality on objects‐with‐methods like this.

Agreed. It's also worth noting that `==` is not _just_ an issue because of functions, but also because of wanting to do things like separate input and output attrs within the platform. Two platforms with the same outputs should be considered equal regardless of their inputs.

---

> The hack to cause a warning or error is cool, but short‐circuiting means it will never catch things reliably.

Yes, it's sad that we can't find a reliable way to print a warning on `==` use, but I think it is good enough to catch most cases.
 
> * I also think it’s valuable to be able to serialize platform definitions to JSON, etc.

This would be possible with a `lib.systems.toJSON` function that uses the same `removeUnwanted` as `equals` does. Sad that you can't _directly_ pass the platform to `builtins.toJSON`, but I don't see a way around this.

----

> That makes me inclined to approaches that separate out data and functions where possible, as sad a limitation as that is.

> * In the long run, I quite strongly believe that we should separate out _inputs_ to platform elaboration from _outputs_.

That would _also_ require the same `==` deprecation, assuming inputs and outputs were both stored within the `platform` structure.

#380342 is attempting to do something _similar_ by capturing inputs in the `override` function's scope.

> * Honestly I’m not sure how much actually comparing platforms for exact equality makes sense as an operation in general…

:+1:
