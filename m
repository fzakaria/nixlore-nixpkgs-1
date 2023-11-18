From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sat, 18 Nov 2023 01:45:56 +0000
Message-ID: <265783.c1817316189@nixpkgs.nixlore.dev>
In-Reply-To: <265783@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#issuecomment-1817316189
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To give a bit of an overview of what's left to be done in my mind:
- I'm still concerned about using `EnvironmentFile` for secrets due to the passage from `man systemd.exec` I quoted above. Given that `/proc/*/environ` *is* protected (sorry I got that part wrong), it *would* be sufficient to do something like `VAR1="$(< ${escapeShellArg cfg.secretFile1})" VAR2="$(< ${escapeShellArg cfg.secretFile2})" ${cfg.package}/bin/${cfg.binary_name} login` in its place. And for the ldap password, you can just use `--secretfile` instead of `--secretenv`
- I also meant to check over the derivation itself in more detail, mostly to see if any pieces of what it's doing can be done in more idiomatic ways. I plan to get to that within the next few hours.
- Then I'd make a final pass for polish issues and option description improvements.

After that I'd be ready to approve.
