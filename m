From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sun, 11 May 2025 16:04:15 +0000
Message-ID: <361571.c2869958586@nixpkgs.nixlore.dev>
In-Reply-To: <361571@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#issuecomment-2869958586
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And the setpassword thing is because it runs the `pihole-FTL` executable to set the config option, and that executable complains unless you give it all the capabilities it needs to run the full daemon.

They run the executable because for some reason they don't let sessions authenticated by the CLI password modify authentication config. Despite the fact you need to read private state files to get that password. :shrug:

It's looking like a pain to give the pihole-FTL executable all the capabilities just to get the `pihole setpassword` command working. Which won't work anyway unless you set `misc.readOnly=false` which is kind of incompatible with the NixOS module anyway. I'm willing to say that's unsupported.

Finally, onto the `ip` command
