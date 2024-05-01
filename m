From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lms: init at 3.51.1
Date: Wed, 01 May 2024 00:35:20 +0000
Message-ID: <305308.c2087771895@nixpkgs.nixlore.dev>
In-Reply-To: <305308@nixpkgs.nixlore.dev>
References: <305308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305308#issuecomment-2087771895
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is ready.
I fixed the systemd service issue. the original service file was `default.service`. I renamed it to `lsmd.service`
Although there's something that I don't understand. 
Why does nix create an extra malformed service file? 
There's another service file `lms.service` that I didn't create. It doesn't work because it doesn't have the `ExecStart` line.

Is there anything wrong with the way I'm packaging it that creates this extra file? 
I also noticed this on another program that I use called `lact`. It has two service files. `lactd.service` that runs the daemon and `lact.service` which is a broken file.
