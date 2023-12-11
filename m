From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking-interfaces: fix rootless ping
Date: Mon, 11 Dec 2023 14:28:54 +0000
Message-ID: <273510.c1850192007@nixpkgs.nixlore.dev>
In-Reply-To: <273510@nixpkgs.nixlore.dev>
References: <273510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273510#issuecomment-1850192007
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The real issue in my eyes is "disabling coredumps changes unrelated settings". Rootless ping not working is just one symptom of that.

I agree, however I would still do this change before installing the systemd defaults unconditionally.
I think fixing ping is safer and can be immediately backported to 23.11. It's also good to set the range explicitely in the NixOS module, rather than depending on systemd not changing it in the future.
