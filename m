From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: home-assistant (sigstore-rekor-types)
Date: Wed, 08 May 2024 18:14:28 +0000
Message-ID: <310122.c2101151157@nixpkgs.nixlore.dev>
In-Reply-To: <310122@nixpkgs.nixlore.dev>
References: <310122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310122#issuecomment-2101151157
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like for some reason pydantic 1.10.14 is dragged in as dependency event though pydantic 2.6.3 is now the default. I don't know Nix or Python well enough to figure out what exactly goes wrong.

nixpkgs [overrides `pydantic` to `pydantic_1`](https://github.com/NixOS/nixpkgs/blob/4f554f0ff09c4cd34ca201c759c29008d1010eac/pkgs/servers/home-assistant/default.nix#L322). Perhaps it's because [hass pins intellifire4py to an ancient version](https://github.com/home-assistant/core/blob/189c07d502fe67e62d031dd6c4088ef259e2e351/requirements_all.txt#L1155)..? I'm not really sure since it does seem to build fine with pydantic 2 here.
