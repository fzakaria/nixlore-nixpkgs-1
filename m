From: "CaptainJawZ" <CaptainJawZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] shiori: 1.5.5 -> 1.7.0
Date: Fri, 03 May 2024 15:37:41 +0000
Message-ID: <307123.c2093261349@nixpkgs.nixlore.dev>
In-Reply-To: <307123@nixpkgs.nixlore.dev>
References: <307123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307123#issuecomment-2093261349
X-GitHub-Login: CaptainJawZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qbit @Mic92 

I noticed there is a bug, caused by line 110 and maybe 50?:
RootDirectory = "/run/shiori";

(in my defense one of the OG lines not my addition teehee)

Upon rebooting the computer, shiori can't find anything from BindReadOnlyPaths.

But! if you run a sudo systemctl restart shiori, it reads them.

Meaning that everytime you reboot your computer, it will stop connecting to postgres, but it will do so if you reload the systemd unit. 

I was wondering if there is something you guys would advice me do about it, I thought of simply removing the lines but that would mess with the original intent of having this module hardened.
