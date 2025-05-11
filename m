From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DHCP on network bridges
Date: Sun, 11 May 2025 21:27:37 +0000
Message-ID: <355450.c2870209659@nixpkgs.nixlore.dev>
In-Reply-To: <355450@nixpkgs.nixlore.dev>
References: <355450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355450#issuecomment-2870209659
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just hit this - the problem seems to be that dhcpcd ignores bridge interfaces unless they are explicitly declared, but the nixos module will not explicitly declare them if the global "useDHCP" setting is true (which it is by default.)
