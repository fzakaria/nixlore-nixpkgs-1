From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rosetta: Support AOT caching
Date: Mon, 05 Aug 2024 12:50:58 +0000
Message-ID: <330829.c2269001433@nixpkgs.nixlore.dev>
In-Reply-To: <330829@nixpkgs.nixlore.dev>
References: <330829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330829#issuecomment-2269001433
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason `rosettad` ignores whatever config I give it and always listens on `$CACHE_DIRECTORY/rosetad/uds/rosetta.sock` whilst `roesetta` tries to connect to the configured `/run/rosettad/rosetta.sock`  .

I have been stracing the binary and checking around in gdb and i'm pretty convinced this is a bug on Apple's side.

As a workaround I had to:

1. Change the permissions of the socket so all users can read it`sudo chmod ga+w /var/cache/rosettad/uds/rosetta.sock`
2. Create a symlink `sudo ln -s /var/cache/rosettad/uds/rosetta.sock /run/rosettad/rosetta.sock`


I opened a Feedback number with Apple on the issue FB14580944
