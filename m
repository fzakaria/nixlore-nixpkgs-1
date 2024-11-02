From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: don't depend on setup hooks' bash eval
Date: Sat, 02 Nov 2024 13:44:34 +0000
Message-ID: <352976.c2452995007@nixpkgs.nixlore.dev>
In-Reply-To: <352976@nixpkgs.nixlore.dev>
References: <352976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352976#issuecomment-2452995007
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> external overrides are exactly that, right?

My thinking too. Overlays can access `lib.version` but there's little to no control over propagated stuff, including the hooks.

> Uhm, isn't that the case with every change to stdenv / any hook etc

Yes. I'd reckon it's OK because we're rather conservative about touching stdenv and hooks (EDIT: isn't this how structuredAttrs still aren't the default?..). Which I reckon we are at least partly because we don't know how people might be (ab)using nixpkgs "internals" out-of-tree. We could know a tad more if we advertised a more explicit interface, e.g. versioning
