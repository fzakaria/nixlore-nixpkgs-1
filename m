From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd functions changed or broken running networkd and NixOS 23.11
Date: Fri, 08 Dec 2023 15:18:01 +0000
Message-ID: <272426.c1847359301@nixpkgs.nixlore.dev>
In-Reply-To: <272426@nixpkgs.nixlore.dev>
References: <272426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272426#issuecomment-1847359301
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By the way: How do we know nscd is the culprit here? Have singled out this is not a regession in systemd-resolved itself?

The issue does not surface when no nscd-ish daemon listens to the nscd socket. 

In that case, the glibc client code fallbacks to the "local" NSS mechanism. IE. it directly loads the host NSS module to the program address space. 

When you do this, the hostent resolution works as expected. Obviously: in such a setup, you're likely to hit the NSS ABI incompabilities down the road.
