From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] judy: make build reproducible by removing timestamps from manpages and LC_UUID on macos
Date: Mon, 07 Apr 2025 08:53:47 +0000
Message-ID: <394620.c2782511345@nixpkgs.nixlore.dev>
In-Reply-To: <394620@nixpkgs.nixlore.dev>
References: <394620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394620#issuecomment-2782511345
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > But for some reason, setting the install name does indeed fix it.
> 
> 
> 
> Interesting. For my understanding: does that mean your issue issue with gtkwave/yosys is also resolved? or does that remain? Do you understand exactly what is going wrong?

No, I mean it fixes the non-reproducibility - that's the reason why Judy is reproducible right now. Setting the install name is the same thing that breaks gtkwave/yosys.

I think gtkwave is broken because it doesn't have Judy in its RPATH, but I didn't dig into it that deeply - I think having install names be absolute on macOS is pretty standard, so it isn't really a problem that gtkwave relies on it, particularly when it wasn't actually the source of the non-reproducibility.
