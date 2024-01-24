From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [NixOS 23.11] Podman DNS resolution failure
Date: Wed, 24 Jan 2024 07:52:00 +0000
Message-ID: <272480.c1907579816@nixpkgs.nixlore.dev>
In-Reply-To: <272480@nixpkgs.nixlore.dev>
References: <272480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272480#issuecomment-1907579816
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, we can modify the firewall rule to use a wildcard like `podman+` to cover all interfaces starting with the prefix podman. However, the user can set arbitrary interface names for interfaces created at runtime. So I don't think we can fix every case here.

That's also why I thought the default interface case is enough for a convenient automatic firewall opening. If the user has more interfaces, the firewall configuration needs to be set accordingly.

Any thoughts on how to proceed? Maybe add some documentation?

Regarding nftables, since AFAIK there isn't yet a composable way to add new firewall rules I don't think we can solve that in the podman module itself.
