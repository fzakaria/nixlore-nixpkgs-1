From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/stalwart-mail: webadmin improperly configured
Date: Thu, 29 May 2025 09:47:08 +0000
Message-ID: <411351.c2918878495@nixpkgs.nixlore.dev>
In-Reply-To: <411351@nixpkgs.nixlore.dev>
References: <411351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411351#issuecomment-2918878495
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i am a bit confused as to why this didn't happen to my server so far

@zimward Stalwart only updates the webadmin when you click the update button explicitly or when it is deleted from the filesystem. Since it is stored under `/tmp` (because the options to move it to `/var/cache/stalwart-mail` are incorrect), it is probably deleted from your system every reboot (or not at all if you don't clear /tmp on boot).
So if you haven't rebooted your system since the 0.12.x update upstream, that's why
