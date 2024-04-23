From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mathemagix: init at 11126
Date: Tue, 23 Apr 2024 15:39:52 +0000
Message-ID: <305952.rc1576480964@nixpkgs.nixlore.dev>
In-Reply-To: <305952.patch.647738b3277a@nixpkgs.nixlore.dev>
References: <305952@nixpkgs.nixlore.dev> <305952.patch.647738b3277a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305952#discussion_r1576480964
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mathemagix/package.nix b/pkgs/by-name/ma/mathemagix/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  pname = "mathemagix";
> +  version = "11126";
> +
> +  src = fetchsvn {
> +    url = "https://subversion.renater.fr/anonscm/svn/mmx/";
> +    rev = 11126;

```suggestion
    rev = lib.toInt finalAttrs.version;
```

(not necessary, needing finalAttrs)
