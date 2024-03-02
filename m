From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/initrd-ssh: Generate host keys if not set
Date: Sat, 02 Mar 2024 13:35:11 +0000
Message-ID: <292036.c1974798741@nixpkgs.nixlore.dev>
In-Reply-To: <292036@nixpkgs.nixlore.dev>
References: <292036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292036#issuecomment-1974798741
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> probably it will generate a new key on bootup every time, because initrd storage is ephemeral. i noted this in the hostkeys description

This is not sane behaviour IMHO. I'd prefer to have an eval abort over this in almost every case.

If anything, there should be an additional enable option which enables the auto-generation and then sets the key file option to the path it will be auto-generated under.

I'm still failing to see the case for an unstable host key in the initrd though.
