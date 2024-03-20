From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: add openssh as input and fix path to the ssh(1) executable
Date: Wed, 20 Mar 2024 08:32:14 +0000
Message-ID: <297154.c2009026796@nixpkgs.nixlore.dev>
In-Reply-To: <297154@nixpkgs.nixlore.dev>
References: <297154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297154#issuecomment-2009026796
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In terms of build inputs, I'd leave this as it is.

How about we replace `/usr/bin/ssh` with `ssh`, patch it to use `execvp` instead of `execv`, so whichever `ssh` user chose to have in their `PATH` (as we have _n_ variants of OpenSSH) it will work with all of them as expected without depending on any in particular.
