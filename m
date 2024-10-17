From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-containers: inherit {base,extra}Modules
Date: Thu, 17 Oct 2024 21:10:24 +0000
Message-ID: <349163.c2420580289@nixpkgs.nixlore.dev>
In-Reply-To: <349163@nixpkgs.nixlore.dev>
References: <349163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349163#issuecomment-2420580289
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's just what users expect from a container, to be unaffected by host configuration.

Well, `baseModules` clearly aren't "host configuration", so the question is are `extraModules`? Just looking at the code that's already there, I'd expect one to draw the line at `modules`. 

Put another way, I observe that it is a recurrent need for me, and I'm not doing anything special, to inject generic/host-agnostic modules into `nixosSystem` such that they'd propagate into containers and microVMs, same as they propagate into specialisations with `inheritParent = false`. If `extraModules` aren't the right knob, then maybe we should invent one.
