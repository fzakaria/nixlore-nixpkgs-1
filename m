From: "benjamb" <benjamb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openstack-metadata-fetcher does not decompress gzip compressed user-data
Date: Thu, 16 Nov 2023 11:42:08 +0000
Message-ID: <267872.c1814282610@nixpkgs.nixlore.dev>
In-Reply-To: <267872@nixpkgs.nixlore.dev>
References: <267872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267872#issuecomment-1814282610
X-GitHub-Login: benjamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@endgame I couldn't find any official maintainers for these configs, I pinged whoever seem to have the most commits touching this, apologies.

With regards to your question, I'm not so sure. I'm fairly new to Nix and NixOS, but I would lean towards falling back to standard cloud-init behaviour if the userdata is not a Nix expression. Especially since the fact this can be a Nix expression does not seem to be clearly documented anywhere (or perhaps I'm just looking in the wrong places).

Turns out even if I send the user-data decompressed it again seems to incorrectly believe the data to be a Nix expression, when it is in fact multi-part MIME configuration.
