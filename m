From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc: apply patch removing the usage of polyfill.io in the templates
Date: Wed, 26 Jun 2024 20:58:13 +0000
Message-ID: <322669.c2192616308@nixpkgs.nixlore.dev>
In-Reply-To: <322669@nixpkgs.nixlore.dev>
References: <322669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322669#issuecomment-2192616308
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have validated that this fix works, thanks for the reproducer! Seeing that this is a security issue and that the patch is an already applied and released change from upstream this is a no brainer.

However this override belongs in configuration-common.nix instead of configuration-nix.nix and there is a handy appendPatch helper which can be used instead of overrideCabal.
