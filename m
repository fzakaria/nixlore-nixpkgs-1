From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tree-sitter-grammars: Enable grammar testing
Date: Sun, 07 Dec 2025 22:39:20 +0000
Message-ID: <391520.rc2596662620@nixpkgs.nixlore.dev>
In-Reply-To: <391520.patch.a709b70b896d@nixpkgs.nixlore.dev>
References: <391520@nixpkgs.nixlore.dev> <391520.patch.a709b70b896d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391520#discussion_r2596662620
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammar.nix b/pkgs/development/tools/parsing/tree-sitter/grammar.nix
> @@ -14,6 +15,7 @@
>    src,
>    location ? null,
>    generate ? false,
> +  broken ? false,

seems like it is `brokenTests` rather than the whole grammar ? might be best to add overrides for those grammars in an overrides.nix rather than automate it. Among the advantages is that we dont introduce a new setting `broken`, it would be `doCheck = false` like for every other package, and it encodes it just in overrides.nix rather than the json + nix.
