From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opentofu: plugins not found due to missing registry override
Date: Wed, 07 Feb 2024 08:53:24 +0000
Message-ID: <283015.c1931557678@nixpkgs.nixlore.dev>
In-Reply-To: <283015@nixpkgs.nixlore.dev>
References: <283015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283015#issuecomment-1931557678
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, it seems like OpenTofu doesn't have a choice - the Terraform Registry's ToS doesn't allow OpenTofu to use it ([source](https://github.com/opentofu/roadmap/issues/24#issuecomment-1699535216)).

It doesn't look like we're downloading providers from the registry, so we shouldn't be running afoul of that clause. We just need to use a different folder name for Terraform (`registry.terraform.io`) and OpenTofu (`registry.opentofu.org`). I don't think that's impossible to implement (at least, after a brief glance at the `terraform-providers` implementation).
