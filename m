From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Mon, 11 Dec 2023 00:43:19 +0000
Message-ID: <270537.rc1421853712@nixpkgs.nixlore.dev>
In-Reply-To: <270537.r1774128806@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev> <270537.r1774128806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#discussion_r1421853712
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/packages-from-directory/default.nix b/lib/tests/packages-from-directory/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  package = name:
> +    writeTextFile {
> +      inherit name;
> +      text = name;
> +    };
> +in
> +assert packages == {
> +  a = package "a";

You can put this fairly directly into `lib/tests/misc.nix`, no need to create a derivation as a result.
