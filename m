From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rendering crashing in kdenlive (again)
Date: Thu, 15 Aug 2024 16:35:20 +0000
Message-ID: <329747.c2291682616@nixpkgs.nixlore.dev>
In-Reply-To: <329747@nixpkgs.nixlore.dev>
References: <329747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329747#issuecomment-2291682616
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That sounds very wrong because you have defaults from two different kdenlive versions in there.

I can tell you that I've never touched `kdenliverc` prior to this debugging session. I didn't even know it existed. Those lines seem to be automatically populated on demand. Most likely, these lines were simply generated at different times, and so they picked up different paths to the "current" version of `kdenlive`.

Also, the fact that these paths are different **from each other** is mostly irrelevant in this case. The real problem is that they are cached once and aren't updated when a different version of `kdenlive` is used.
