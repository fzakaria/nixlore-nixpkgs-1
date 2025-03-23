From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: update containerd version
Date: Sun, 23 Mar 2025 11:17:03 +0000
Message-ID: <392169.c2746153342@nixpkgs.nixlore.dev>
In-Reply-To: <392169@nixpkgs.nixlore.dev>
References: <392169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392169#issuecomment-2746153342
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report.

> Spoke too soon, after a reboot my k3s cluster is still dead in the water.

Yeah unfortunately this only overrides the containerd version used to build the containerd shim, so it won't overwrite the containerd version bundled into k3s. Have a look at https://github.com/NixOS/nixpkgs/issues/391969#issuecomment-2746147073 for a quick workaround.

> (Additionally, as a regular k3s user I'd be happy to add myself as a maintainer to k3s if more help is needed/desired)

That would be great! You only have to make a PR that adds yourself to the k3s maintainers. See the commit that added me as an example https://github.com/NixOS/nixpkgs/pull/327133/commits/b9f397d445b52316eaf08b9d5072fe194ab482ec
