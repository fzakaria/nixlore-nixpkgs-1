From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] judy: make build reproducible by removing timestamps from manpages and LC_UUID on macos
Date: Mon, 07 Apr 2025 08:20:49 +0000
Message-ID: <394620.c2782421422@nixpkgs.nixlore.dev>
In-Reply-To: <394620@nixpkgs.nixlore.dev>
References: <394620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394620#issuecomment-2782421422
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The change to use `@rpath/*` instead of the absolute path broke gtkwave (and in turn yosys) on Darwin.
> 
> I don't think the install name having `.check` at the end of it is what was actually making this unreproducible: the part of the diff that shows `.check` is `otool` regurgitating its input file path, not printing something that was actually stored in the binary.

Yes, I agree: within the build the full path should be `/nix/store/lxs308hysy5fb4mxmd2ns8rhn58nxp3c-judy-1.0.5` also for the `--check` incantation

> But for some reason, setting the install name does indeed fix it.

Interesting. For my understanding: does that mean your issue issue with gtkwave/yosys is also resolved? or does that remain? Do you understand exactly what is going wrong?
