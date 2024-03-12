From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch to a different default builder language
Date: Tue, 12 Mar 2024 14:56:06 +0000
Message-ID: <295040.c1991847218@nixpkgs.nixlore.dev>
In-Reply-To: <295040@nixpkgs.nixlore.dev>
References: <295040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295040#issuecomment-1991847218
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about the language-agnostic interface you and @DavHau suggested?

What is the interface, if not execv + working directory?
That's pretty much what a derivation is. `builder` and `args` are literally `execv` and you get a transient working directory from Nix.
If you put bash there, you can use it to delegate the whole process or parts of it to other languages.
`setup.sh` is mostly just an elaborate way to "do stuff in sequence", and communication between phases rarely extends beyond the contents of the working directory.
I don't recall a concrete proposal, but I suppose you could let each phase or "builder program" write a file with environment variables that it would like to pass to the next things that will run, and make `setup.sh` (or its replacement) load that.



> Precisely because it isn't the default (the point of this issue) or even a documented option

Here's an example in the Nix manual for how you could use python instead of bash https://nixos.org/manual/nix/stable/language/derivations#attr-builder


> I think it would be seen as unnecessary except for the absolute biggest scripts.

That's because usually it is unnecessary, but I'll admit that a bash script can have too much inertia at its sell-by date. Is that a problem with bash or with the contributors who don't, or don't want to recognize that their solution has outgrown a shell language.


> Meanwhile, small packages continue to suffer from bash pitfalls.

Sure, although I would reserve that word for _actual_ suffering, and not "first world problems" like this.

It's that we're going to disagree on the severity of the issue, so let's make this discussion actionable.
What does it take to make using other languages inside a derivation easier?

Here's what I would recommend:

- Add a  helper function to change the bash variables according to the contents of a file in a standard location, to be written by scripts in other languages, so that they can integrate fully into the phases (instead of the 95% integration that's execv). This way bash use can be reduced to the part that is pretty reliable: invoking other scripts.

- Promote the use of other languages in documentation. Reference documentation should usually stick to simple examples, such as simple commands, but more elaborate examples and nix.dev could invoke a different language.
