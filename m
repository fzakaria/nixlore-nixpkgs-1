From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd functions changed or broken running networkd and NixOS 23.11
Date: Wed, 06 Dec 2023 14:14:15 +0000
Message-ID: <272426.c1842970781@nixpkgs.nixlore.dev>
In-Reply-To: <272426@nixpkgs.nixlore.dev>
References: <272426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272426#issuecomment-1842970781
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah…

Random thought: maybe they're not supporting the gethostbyaddr/gethostbyname legacy interfaces in their implementation. That's the main difference here between before and after the bump: we're not using gethostbyaddr for the legacy interfaces anymore.

Regardless, it's preferable to be aligned with Nscd rather than fixing systemd bugs on the Nsncd boundary.

Maybe the next step is to write a minimal repro directly hitting the gethostbyaddr/getaddrinfo systemd NSS interfaces and see if we see the same bug at this boundary. And if we see the same bug, fix it in the systemd NSS module.
