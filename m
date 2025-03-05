From: "Colecf" <Colecf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam / steam-run: programs run with steam-run cannot access steam game's tmp files
Date: Wed, 05 Mar 2025 05:37:03 +0000
Message-ID: <381923.c2699903501@nixpkgs.nixlore.dev>
In-Reply-To: <381923@nixpkgs.nixlore.dev>
References: <381923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381923#issuecomment-2699903501
X-GitHub-Login: Colecf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into issues with the private tmp folder. I found 2 more usecases:

- PROTON_DUMP_DEBUG_COMMANDS dumps files to /tmp, where they can't be retrieved because steam-run gets a different /tmp
- I'm not sure why this is, but in my testing, running tasklist through proton + cmd.exe would only show running steam games when privateTmp was false. I wanted this to get the windows pid of a steam game for attaching to it with Textractor.

I made a pull request to re-allow overriding privateTmp, please take a look when you have a chance: https://github.com/NixOS/nixpkgs/pull/387186
