From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: --add-flags arguments now properly escaped
Date: Fri, 11 Apr 2025 04:57:58 +0000
Message-ID: <397604.c2795836279@nixpkgs.nixlore.dev>
In-Reply-To: <397604@nixpkgs.nixlore.dev>
References: <397604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397604#issuecomment-2795836279
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, to be clear to people on the actual usecase for this function.

its mostly for systems that refuse things that arent actual binaries being used as shebang interpreters as far as I can tell.

Some people think its going to be faster because its compiled.

Its not. At least not from my testing. Bash was made for this. Measuring the difference at all would be challenging.

But if your system wont let you wrap python and use it in a shebang unless its a binary, this is the way to go.

So it should be used for such programs.

And if you want to let people pass --run as an argument, the standard makeWrapper is always going to be the better bet for speed, even if thats implemented for this function, because it already is bash, it can just be ran with no bells and whistles inline.

But nonetheless, this is a bug and should be fixed in my opinion.
