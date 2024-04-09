From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.options.filterOptions
Date: Tue, 09 Apr 2024 17:40:53 +0000
Message-ID: <295337.c2045763741@nixpkgs.nixlore.dev>
In-Reply-To: <295337@nixpkgs.nixlore.dev>
References: <295337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295337#issuecomment-2045763741
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a potentially cleaner alternative: If you create a submodule of all the options that you want to generate documentation for, you can use `options.my.submodule.type.getSubOptions [ "my" "submodule" ]`, e.g. for [`services.maubot.settings`](https://github.com/NixOS/nixpkgs/blob/13cc5799321ebb1636e9df71cf592a239a62e81b/nixos/modules/services/matrix/maubot.nix#L118-L127):

```nix
pkgs.nixosOptionsDoc {
  options = options.services.maubot.settings.type.getSubOptions [ ];
  # ...;
}
```

You can change the `[ ]` to `[ "my" "submodule" ]` to generate the prefixed options instead if desired.
