From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wpa_supplicant: Ensure the generated config isn't world-readable
Date: Mon, 20 Nov 2023 19:27:55 +0000
Message-ID: <267693.c1819670950@nixpkgs.nixlore.dev>
In-Reply-To: <267693@nixpkgs.nixlore.dev>
References: <267693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267693#issuecomment-1819670950
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❯ stat /run/wpa_supplicant/
> Access: (0750/drwxr-x---)  Uid: (    0/    root)   Gid: (    1/   wheel)

So to summarize, this is the issue. I would not expect that directory to have the mode `750` when I specify `RuntimeDirectoryMode = "700";`, correct?
