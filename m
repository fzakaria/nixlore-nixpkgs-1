From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: init at 8293_stable
Date: Thu, 04 Jul 2024 07:12:02 +0000
Message-ID: <324183.rc1665238970@nixpkgs.nixlore.dev>
In-Reply-To: <324183.rc1665232814@nixpkgs.nixlore.dev>
References: <324183@nixpkgs.nixlore.dev> <324183.rc1665232814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324183#discussion_r1665238970
X-GitHub-Login: kini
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

Sure. I wasn't doing that for conciseness but for flexibility in case the derivation needed to be cloned with a different name or something (I've seen this happen with a few packages in the past I think). But that's premature optimization so I'll get rid of it as you suggest.
