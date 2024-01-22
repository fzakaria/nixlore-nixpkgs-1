From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lokinet useLocally messes up DNS
Date: Mon, 22 Jan 2024 23:18:33 +0000
Message-ID: <275512.c1905003582@nixpkgs.nixlore.dev>
In-Reply-To: <275512@nixpkgs.nixlore.dev>
References: <275512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275512#issuecomment-1905003582
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After having spent more time learning Nix, and looking over the code again just now. It appears that `settings.dns.upstream` isn't used at all.

But on the positive side, it seems I can solve my problem by leaving `useLocally = false` and simply finding a way to add 127.3.2.1 to my nameservers. But I can't seem to add 127.3.2.1 to my nameservers without resolv.conf removing all other servers. Very peculiar. (I'm using Network Manager) So I'm still stuck for now.
