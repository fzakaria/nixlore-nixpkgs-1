From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: improve fake pg_config in default output
Date: Tue, 17 Dec 2024 19:01:58 +0000
Message-ID: <341421.c2549367605@nixpkgs.nixlore.dev>
In-Reply-To: <341421@nixpkgs.nixlore.dev>
References: <341421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341421#issuecomment-2549367605
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.. so the fake pg_config in the default output is needed to make the pg_config in the -dev output work.

But it seems in this case it's an "installation" problem. I'm not exactly sure how `environment.systemPackages` (or services.postgresql) works, since I am only using nix, not NixOS, so far...

... but can we avoid "installing" or avoid "making available" the pg_config from the default output? @Ma27

It really makes no sense to be able to call the fake pg_config like that.
