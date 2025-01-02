From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kea doesn't provide the client an IP if networkd is enabled
Date: Thu, 02 Jan 2025 18:52:13 +0000
Message-ID: <331630.c2568221454@nixpkgs.nixlore.dev>
In-Reply-To: <331630@nixpkgs.nixlore.dev>
References: <331630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331630#issuecomment-2568221454
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to the above: I can confirm that if *any* interface has `DHCPServer=true` set (tested without `ServerAddress=`, but that _might_ not make a difference), systemd will listen on the wildcard address and occupy :67/udp for anything else on any other interface.
