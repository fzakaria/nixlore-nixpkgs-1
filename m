From: "andersonjoseph" <andersonjoseph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Fri, 02 Jan 2026 18:38:22 +0000
Message-ID: <406725.c3706004224@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-3706004224
X-GitHub-Login: andersonjoseph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I could use some help getting meshnet working. Please base your changes around my feature branch `nordvpn-meshnet`. Ty

I will take a look when I get home from holiday travel (in a couple of hours) 👌

---

[Update here](https://github.com/different-error/nixpkgs/pull/1)

TL;DR: I got Meshnet working, but it tries to edit /etc/hosts, which causes permission errors.
I can force it to work by changing the file mode to `0644`, but that's a dirty hack. 

If anyone knows a clean way to grant write permissions to /etc/hosts, it would be great. Another solution is to send a patch with a [--no-ns-hosts](https://discourse.nixos.org/t/vpn-slice-in-nixos-wants-write-access-to-etc-hosts/18540/5#:~:text=to%20add%20option-,%2D%2Dno%2Dns%2Dhosts,-to%20vpn%2Dslice) flag to the upstream repo so we can disable the write attempts and handle hostnames declaratively.
