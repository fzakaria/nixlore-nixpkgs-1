From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: init at 8293_stable
Date: Thu, 04 Jul 2024 07:06:30 +0000
Message-ID: <324183.rc1665232814@nixpkgs.nixlore.dev>
In-Reply-To: <324183.patch.ad3a9e9cab0a@nixpkgs.nixlore.dev>
References: <324183@nixpkgs.nixlore.dev> <324183.patch.ad3a9e9cab0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324183#discussion_r1665232814
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avdump3/package.nix b/pkgs/by-name/av/avdump3/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchzip {
> +    url = "https://cdn.anidb.net/client/avdump3/avdump3_8293_stable.zip";
> +    hash = "sha256-H9Sn3I4S9CmymKIMHVagDy+7svHs285S3EJgYQo+ks0=";
> +    stripRoot = false;
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/${pname} $out/bin

Don't reference pname here and there, that doesn't make life better (btw `${pname}` has 8 characters and `avdump3` has 7)
