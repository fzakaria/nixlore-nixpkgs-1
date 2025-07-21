From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rundeck-cli: fix missing `java.logging` module
Date: Mon, 21 Jul 2025 19:30:36 +0000
Message-ID: <423987.c3098127654@nixpkgs.nixlore.dev>
In-Reply-To: <423987@nixpkgs.nixlore.dev>
References: <423987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423987#issuecomment-3098127654
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO, using a `jre` is fine: but, if you use many different java apps, all using their own specialized `jre`, you might start using more space than if you were to just use the whole `jdk` (or `jre` with all run-time modules) everywhere.

I agree that's a concern

> Though it's very unlikely that you're gonna need like 6 different java CLI tools at the same time....

That's true, but there's overhead in just having them all in nixpkgs (and thus the binary cache)

> Maybe we should provide a "`jre` with all run-time modules" in nixpkgs. WDYT?

I used to be skeptical of this idea (when I introduced the `jre.nix` concept), but I just checked and it does seem "`jre` with all modules enabled" is actually significantly smaller than `jdk`. Also, for some packages, depending on `jdk` separately from `jre` could make it easier to override the jre (but not the jdk) to further tune resulting images.

> (I mean, temurin has one, so why not provide an openjdk one too?)

I'm still somewhat concerned about the number of JVMs we ship, but perhaps if we have this general-purpose JRE we can drop all 'minimal' JREs except for `jre_minimal` (and instruct people that want to tune their image size to build their own bespoke jre based on that)?
