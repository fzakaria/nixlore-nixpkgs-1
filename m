From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `libconfuse` support to `pkgs.formats`
Date: Mon, 26 May 2025 01:59:15 +0000
Message-ID: <401565.c2908300199@nixpkgs.nixlore.dev>
In-Reply-To: <401565@nixpkgs.nixlore.dev>
References: <401565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401565#issuecomment-2908300199
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However I would _not_ want this to be the layout for the NixOS options, because it's more annoying to write for little gain.

If it's annoying to write (and read) for module options, then it's also going to be annoying to write/read for users not using the module system.

> The two formats seem to be pretty different in terms of syntax and features. Is that worth it?

So far, I'd been working under the assumption that they were essentially identical. There are some subtle differences, e.g. importing files uses a different syntax.

But are there any differences for things that can be represented as nix? If not, I think it's worth it to use a common impl. If there are minor differences, this could be represented as `pkgs.format` _options_ (many nixpkgs formats are customizable).

If there are significant differences to the parts of the config format that'd be representable as nix (lists, sections, etc) then I agree, there's not much benefit to having one shared format impl, although maybe some parts of the impl could still reuse code if there's a lot of very similar code.
