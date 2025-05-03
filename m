From: "vacy" <vacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Service borgbackup.jobs fails if username of user define in users.users is not equal to users.users attribute set
Date: Sat, 03 May 2025 00:12:42 +0000
Message-ID: <363826.c2848303036@nixpkgs.nixlore.dev>
In-Reply-To: <363826@nixpkgs.nixlore.dev>
References: <363826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363826#issuecomment-2848303036
X-GitHub-Login: vacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the same problem with borgbackup.
This one is kinda different, since its a dynamic user created from a nixos module.
service module is photoprism.
That said... you don't really have an influence on how that user is created... except, well not create it dynamically.
I was able to workaround by creating that user as a regular one.

But @PhilippWoelfel,  that does not seem to be sufficient for your case. Sorry!

edit:/
you can workaround this:
systemd.services.\<name\>.serviceConfig.User = lib.mkForce Bob;
