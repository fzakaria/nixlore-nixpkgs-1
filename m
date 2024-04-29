From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: Add extension azure-devops
Date: Mon, 29 Apr 2024 06:10:46 +0000
Message-ID: <306408.c2081954628@nixpkgs.nixlore.dev>
In-Reply-To: <306408@nixpkgs.nixlore.dev>
References: <306408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306408#issuecomment-2081954628
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah thank you for pointing that out. I assumed because its dependency was already [specified in the "parent derivation"](https://github.com/NixOS/nixpkgs/blob/f104d62b274da7e5f9296b439fa50a012ecfc3f2/pkgs/tools/admin/azure-cli/default.nix#L188) (without which azure-devops is not usable), it would not count as "actual" external dependency and thus not have to be specified again.

Well, technically you are right, I guess it would just work with the parent having the dependency. The problem is rather about the semi-automated way of updating that file, which consists of deleting all extensions from the set and inserting the new output from the query-extensions-index.sh mentioned in the header. `azure-devops` isn't contained in that output so it would get lost during extension update.

> But I assume removing `distro` form `azurecli` dependencies would unexpectedly break `azure-devops` then, correct?

Yes, that another good reason to add it there.

> Only started getting into `nix` last month, so I'm still a bit fuzzy about best practices…

Happy to have you on board. :)
