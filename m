From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta: warn about misinterpreted *Array variables
Date: Sun, 18 Aug 2024 21:05:55 +0000
Message-ID: <335110.c2295389968@nixpkgs.nixlore.dev>
In-Reply-To: <335110@nixpkgs.nixlore.dev>
References: <335110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335110#issuecomment-2295389968
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> using *Array in nix code (with **or without** structured attrs, really...) is not what this was intended for [emphasis added]

I'm not sure I fully understand the sentiment: with `__structuredAttrs` I read `*Array` variables in Nix as initial values for the hooks, which is maybe not as cool as immutable values, but is valid

> pytestFlagsArray seems much more common than pytestFlags. I don’t know why.

The hook is funny indeed (let's get rid of this non-sense too), but yeah we literally have the Nixpkgs manual saying "use pytestFlagsArray, here's a code example", and I'm pretty sure I can find examples in Nixpkgs where `pytestFlagsArray` would contain backslash-escaped spaces...

---

I haven't touched anything over the weekend, but I agree with the plan formed above: we fix in-tree users by upgrading them to __structuredAttrs or by exception, introduce a warning with the "will become an error" phrasing, and schedule a hard error.
