From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "linux-builder: remove DNS hack for libslirp"
Date: Thu, 12 Jun 2025 17:23:05 +0000
Message-ID: <416187.c2967648496@nixpkgs.nixlore.dev>
In-Reply-To: <416187@nixpkgs.nixlore.dev>
References: <416187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416187#issuecomment-2967648496
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI the issue I saw is because of another bug in `libslirp` where it doesn't honor a non-standard port for DNS services. I'm using Viscosity VPN and in Full DNS mode it sets up a custom DNS server on 127.0.0.1 with a non-standard port and expects all requests to go through it, but `libslirp` only extracts the IP address from `libresolv`, ignoring the port number, so it sends the requests to the wrong port.

I will look into [patching](https://gitlab.freedesktop.org/slirp/libslirp/-/merge_requests/153) `libslirp` and once we have a fix, we can re-revert this.
