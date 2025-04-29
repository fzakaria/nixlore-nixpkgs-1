From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: 0.9.36 -> 0.9.38
Date: Tue, 29 Apr 2025 16:39:40 +0000
Message-ID: <401550.c2839550270@nixpkgs.nixlore.dev>
In-Reply-To: <401550@nixpkgs.nixlore.dev>
References: <401550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401550#issuecomment-2839550270
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Yeah, I don't think that will work as I imagine the file won't be created on the users' machines. Let's just wrap the executable, then.
> 
> Hm but we would have to wrap `pnpm` not `readest`, no? That is if I understand correctly that the telemetry belongs to building not executing.

Ah, I misunderstood. I thought this was some runtime telemetry. Yeah, we don't have to do this then, since networking is disabled by default on Linux builds (because of the [sandbox](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#tested-using-sandboxing)).
