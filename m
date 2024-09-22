From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: deprecate latestCompatibleLinuxPackages
Date: Sun, 22 Sep 2024 08:21:55 +0000
Message-ID: <341596.c2366009639@nixpkgs.nixlore.dev>
In-Reply-To: <341596@nixpkgs.nixlore.dev>
References: <341596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341596#issuecomment-2366009639
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that you could just copy the mechanism to select the latest compatible linuxPackages to your own config if you really need it.

It's not something we should have ever had in Nixpkgs though IMHO as its quite fragile and uses tryEval on a bunch of packages. I'd strongly request anyone attempting to include such code into Nixpkgs to reconsider.

The alternative of manually specifying versions always meant increased maintenance overhead for the ZFS maintainers and I think it's clear that they don't want to keep doing it but I can't speak for them.
