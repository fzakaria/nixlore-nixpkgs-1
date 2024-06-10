From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud installation is broken after update to latest unstable
Date: Mon, 10 Jun 2024 08:26:33 +0000
Message-ID: <294588.c2157691139@nixpkgs.nixlore.dev>
In-Reply-To: <294588@nixpkgs.nixlore.dev>
References: <294588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294588#issuecomment-2157691139
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this issue, and for some reason it was because my `config.override.php` pointed to a non-exsistant store path.
I couldn't see any errors in journalctl, and "just" ended up running `systemd-tmpfiles --create` as root. 

It shouldn't be needed. and I'm unsure WHY I had to run it, as that shouldn't be the case.
