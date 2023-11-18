From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sat, 18 Nov 2023 02:59:59 +0000
Message-ID: <265783.c1817341254@nixpkgs.nixlore.dev>
In-Reply-To: <265783@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#issuecomment-1817341254
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still concerned about using EnvironmentFile for secrets due to the passage from man systemd.exec I quoted above. Given that /proc/*/environ is protected (sorry I got that part wrong), it would be sufficient to do something like VAR1="$(< ${escapeShellArg cfg.secretFile1})" VAR2="$(< ${escapeShellArg cfg.secretFile2})" ${cfg.package}/bin/${cfg.binary_name} login in its place. And for the ldap password, you can just use --secretfile instead of --secretenv

Took a gander at this and pushed just now, I have tested that it works.
Taking notes for our own internal stuff, thank ye for yer help.

With that done the rest should be relatively minor.
*flops into bed*
