From: "lierdakil" <lierdakil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The type for options.services.unbound.settings is too narrow
Date: Tue, 12 Mar 2024 13:05:46 +0000
Message-ID: <295126.c1991609434@nixpkgs.nixlore.dev>
In-Reply-To: <295126@nixpkgs.nixlore.dev>
References: <295126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295126#issuecomment-1991609434
X-GitHub-Login: lierdakil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps really something similar to `anything` is the right type, considering the config generator will bail if something's fatally not right
https://github.com/NixOS/nixpkgs/blob/3030f185ba6a4bf4f18b87f345f104e6a6961f34/nixos/modules/services/networking/unbound.nix#L22
and, furthermore, there's now an additional safety net with unbound-checkconf.

That said, `anything`'s merge behaviour isn't quite what we'd want, so a custom type would be preferable. I can't suggest one, though.
