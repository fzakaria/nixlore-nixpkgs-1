From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mongodb-4_4
Date: Wed, 17 Jan 2024 01:09:33 +0000
Message-ID: <281416.c1894771698@nixpkgs.nixlore.dev>
In-Reply-To: <281416@nixpkgs.nixlore.dev>
References: <281416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281416#issuecomment-1894771698
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So 4.4.27 builds these enterprise modules by default now. Including``net-snmp`` and ``openldap`` fixed the build, but I'm not sure what these enterprise modules actually do and I can't find this in the release notes.

Adding ``"--modules="`` to sconFlags seems to disable these modules (still building) (default appears to be``"--modules=enterprise"``). Maybe these two can be added as optional to override if someone wants these built?
