From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{boinc,guix}: Use exec to start the payload binary of the service
Date: Sun, 30 Jun 2024 15:50:31 +0000
Message-ID: <297526.c2198604083@nixpkgs.nixlore.dev>
In-Reply-To: <297526@nixpkgs.nixlore.dev>
References: <297526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297526#issuecomment-2198604083
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The path option: https://search.nixos.org/options?channel=unstable&show=systemd.user.services.%3Cname%3E.path&from=0&size=50&sort=relevance&type=packages&query=path

I don't see that being used in any of the two services. What am I missing?

> I was just following the pattern. Not sure if there is a RFC about this issue.

I'm not aware of any RFC but the `systemd.services.<name>.script` option just creates a shell script with the provided commands, writes the file to the Nix store and then sets `ExecStart` to execute that script. In my personal opinion, all this extra stuff should not be used if it's possible to just use `ExecStart` directly. It also makes debugging easier when one wants to see what is being executed as one can just read the command directly in the unit file instead of having to follow another indirection to the shell script.

I see you've changed three of the four scripts to use `ExecStart` instead, even the script that spans multiple lines. I was sceptical, so I did some testing and this indeed works. [The documentation](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#Command%20lines) also confirms this (see the example with `ExecStart=echo / >/dev/null & \; \` in the first line and `ls` in the second line). Is there anything stopping you from changing the last script as well? To be fair, this is just my personal preference but if you don't see any downsides as well, why not go for it?

I suggest you change the commit messages as they are not accurate anymore.
