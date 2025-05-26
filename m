From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `libconfuse` support to `pkgs.formats`
Date: Mon, 26 May 2025 02:42:14 +0000
Message-ID: <401565.c2908354547@nixpkgs.nixlore.dev>
In-Reply-To: <401565@nixpkgs.nixlore.dev>
References: <401565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401565#issuecomment-2908354547
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it's annoying to write (and read) for module options, then it's also going to be annoying to write/read for users not using the module system.

I thought that was what the mkSection function would be for.

> So far, I'd been working under the assumption that they were essentially identical. There are some subtle differences, e.g. importing files uses a different syntax.
>
> But are there any differences for things that can be represented as nix?

Well, lists and multiline strings are two others I can see right now, and env variables (if you intend to handle those). The lack of documentation on libconfuse's config format makes it kinda hard to tell without looking at the code.

So far it looks like it might just be syntax which can be handled with different formatter function tables or whatever though! To be clear, I'm not necessarily opposed to this, it just seems kind of weird to me to do this here because e.g. all the formats that map 1:1 to json don't have a shared implementation either as far as I'm aware (other than maybe builtins.toJSON and then a converter program, but I'd say that's different).
