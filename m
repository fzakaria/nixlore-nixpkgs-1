From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Fri, 01 Dec 2023 13:12:18 +0000
Message-ID: <269551.c1836098206@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-1836098206
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the issue with the current message

The issue is that it's very long as far as error messages go. Yes, that might be helpful to some users in some cases but it can also be overwhelming.

A large message can easily be large enough to no longer fit onto a single terminal screen in many scenarios, requiring the user to scroll up to see what's even going on.   
I think that error messages should generally be succinct notifications about what is wrong. That's the most important information to the user. Solutions are not what the user needs at that point first and foremost.

If an error message requires me to scroll, that's no longer a simple message, that's documentation. When I run a program, I don't expect to see prose in its output.  
Similar to when I pass `--help` to an unknown prgram where I don't want to have the entire man page printed into my face but a succinct list of what arguments are permitted.

Put lengthy documentation in documentation places and quick info in program output.

Additionally, there is the possibility of the issue of spam as @Mic92 [mentioned](https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1404811873).

I'd prefer a single line and avoid anything longer than a single paragraph. Links to docs are fine as a quick handle to high-quality info on the topic and welcome hand-holding for those who need it to troubleshoot but please don't print documentation into the terminal when an error occurs.

> the advantage of this message is that we can also adapt it to the version of NixOs the user is running (maybe in NixOs 24.11, nix-ld will be replaced with another module, in which case people running NixOs 23.11 will get an error when enabling this new module).

I'm not arguing against the message, I'm arguing against where it is located.

The manual even has CI checks that all mentioned options actually exist, what you described is *less* of an issue if this piece of documentation was in the manual rather than embedded into a binary file.
