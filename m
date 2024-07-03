From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qmplay2: 24.04.07 -> 24.06.16
Date: Wed, 03 Jul 2024 21:25:55 +0000
Message-ID: <321056.rc1664831447@nixpkgs.nixlore.dev>
In-Reply-To: <321056.rc1663037641@nixpkgs.nixlore.dev>
References: <321056@nixpkgs.nixlore.dev> <321056.rc1663037641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321056#discussion_r1664831447
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qm/qmplay2/sources.nix b/pkgs/by-name/qm/qmplay2/sources.nix
> @@ -0,0 +1,21 @@
> [...]
> +        rev = self.version;
> +        fetchSubmodules = true;
> +        hash = "sha256-ECDEyF16GwIKn1raG7J56HFMYk4G6ezwAG2BEy8hUZs=";
> +      };
> +    };
> +  in
> +    self;
> +}

> I can see why you would want to split the source fetchers off the package once they become large, but is there any merit to doing it preemptively?

1. Yes, I think it does. Not a huge merit, but a non-negligible one. 
2. Indeed I got rid of it right now.

> Wouldn't it be easier to both read and write (and possibly evaluate) something like this instead?

This is a matter of personal taste. 
`let-self-in-self` is a bit more typical in Nixpkgs, and I believe it has a clearer intention than merely factoring equal terms. In other words, it is a `rec` without the problems of `rec`.
