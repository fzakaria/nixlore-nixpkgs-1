From: "calebstewart" <calebstewart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/looking-glass: init module
Date: Sun, 09 Jun 2024 06:12:44 +0000
Message-ID: <318204.rc1632176678@nixpkgs.nixlore.dev>
In-Reply-To: <318204.rc1632167258@nixpkgs.nixlore.dev>
References: <318204@nixpkgs.nixlore.dev> <318204.rc1632167258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318204#discussion_r1632176678
X-GitHub-Login: calebstewart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/looking-glass/default.nix b/nixos/modules/programs/looking-glass/default.nix
> @@ -0,0 +1,188 @@
> [...]
> +  generateConfig = settings: lib.generators.toINI {
> +    mkKeyValue = lib.generators.mkKeyValueDefault {
> +      mkValueString = v:
> +        if (true == v) then "yes"
> +        else if (false == v) then "no"
> +        else (lib.generators.mkValueStringDefault {} v);
> +    } "=";
> +  } settings;

I appreciate the feedback! I'll take a look at that documentation, and revisit.
