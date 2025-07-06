From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkminer: 2.8 -> 3.0, .NET 6 -> .NET 8, refactor
Date: Sun, 06 Jul 2025 18:35:44 +0000
Message-ID: <422877.rc2188513746@nixpkgs.nixlore.dev>
In-Reply-To: <422877.patch.0641ef277931@nixpkgs.nixlore.dev>
References: <422877@nixpkgs.nixlore.dev> <422877.patch.0641ef277931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422877#discussion_r2188513746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/networkminer/package.nix b/pkgs/by-name/ne/networkminer/package.nix
> @@ -1,39 +1,37 @@
> [...]
> -    sha256 = "1n2312acq5rq0jizlcfk0crslx3wgcsd836p47nk3pnapzw0cqvv";
> -  };
> +  src =
> +    let
> +      version' = lib.replaceString "." "-" version;
> +    in
> +    fetchzip {
> +      # Upstream does not provide versioned releases, a mirror has been uploaded

We cannot use web.archive.org instead? That is way easier to update and trust.
