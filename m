From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Correct password option docs and add related tests
Date: Mon, 25 Nov 2024 08:15:16 +0000
Message-ID: <310484.rc1856052283@nixpkgs.nixlore.dev>
In-Reply-To: <310484@nixpkgs.nixlore.dev>
References: <310484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310484#discussion_r1856052283
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/password-option-mutable-override-ordering.nix b/nixos/tests/password-option-mutable-override-ordering.nix
> @@ -0,0 +1,150 @@
> [...]
> +
> +    nodes.machine =
> +      { pkgs, ... }:
> +      {
> +        environment.systemPackages = [ pkgs.shadow ];
> +
> +        users = {
> +          mutableUsers = true;

Wouldn't it make sense to merge this with the immutable test, i.e. have two nodes in there and deduplicate the config and assertions as much as possible?
