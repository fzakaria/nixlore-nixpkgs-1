From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpich: optional pmix support
Date: Mon, 18 Dec 2023 13:26:50 +0000
Message-ID: <274804.rc1430142875@nixpkgs.nixlore.dev>
In-Reply-To: <274804.patch.95ae31a015c0@nixpkgs.nixlore.dev>
References: <274804@nixpkgs.nixlore.dev> <274804.patch.95ae31a015c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274804#discussion_r1430142875
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
> @@ -5,6 +5,8 @@
>  , ch4backend
>  # Process manager to build
>  , withPm ? "hydra:gforker"
> +, pmix
> +, pmixSupport ? true

```suggestion
, pmixSupport ? false
, pmix
```

This should default to false. As soon as you turn on PMIx the gforker launcher is not built anymore. PMIx is a more specialist interface, while gforker is the simple one that always works with in a single mode environment.
