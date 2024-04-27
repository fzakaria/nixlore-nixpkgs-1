From: "obreitwi" <obreitwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: Add extension azure-devops
Date: Sat, 27 Apr 2024 20:56:12 +0000
Message-ID: <306408.c2081180686@nixpkgs.nixlore.dev>
In-Reply-To: <306408@nixpkgs.nixlore.dev>
References: <306408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306408#issuecomment-2081180686
X-GitHub-Login: obreitwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `azure-devops` extension has external dependencies and thus can't be placed in the file with generated extensions. The infrastructure to package such extension is part of #306986.

Ah thank you for pointing that out. I assumed because its dependency was already [specified in the "parent derivation"](https://github.com/NixOS/nixpkgs/blob/f104d62b274da7e5f9296b439fa50a012ecfc3f2/pkgs/tools/admin/azure-cli/default.nix#L188) (without which azure-devops is not usable), it would not count as "actual" external dependency and thus not have to be specified again.

But I assume removing `distro` form `azurecli` dependencies would unexpectedly break `azure-devops` then, correct?
Only started getting into `nix` last month, so I'm still a bit fuzzy about best practices…
