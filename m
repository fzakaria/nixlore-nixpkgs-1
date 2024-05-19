From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] java: Populate `$out/lib/jvm`
Date: Sun, 19 May 2024 16:42:47 +0000
Message-ID: <312887.c2119296353@nixpkgs.nixlore.dev>
In-Reply-To: <312887@nixpkgs.nixlore.dev>
References: <312887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312887#issuecomment-2119296353
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm somewhat reluctant about this change: 
* for 'end-user' programs, the JDK should just be specified in the derivation, so for those you shouldn't need this module
* for 'developer' environments, the 'appropriate' JDKs might differ per project, so installing them 'globally' as a module doesn't make too much sense.

Having let this simmer for a while, I think I would prefer the approach of having each JDK contribute itself to a `JAVA_HOMES` environment variable (similar to how it sets the `JAVA_HOME`, but allowing multiple values).

That said, as this topic has been stagnant for a while, I'd be supportive of this change as well, just to get things unstuck and gain some more experience on how this works out in practice ;)
