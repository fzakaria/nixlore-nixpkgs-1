From: "CaptainJawZ" <CaptainJawZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webcomix: init at 3.11.0
Date: Wed, 04 Dec 2024 20:10:31 +0000
Message-ID: <361354.rc1870218290@nixpkgs.nixlore.dev>
In-Reply-To: <361354.rc1867180830@nixpkgs.nixlore.dev>
References: <361354@nixpkgs.nixlore.dev> <361354.rc1867180830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361354#discussion_r1870218290
X-GitHub-Login: CaptainJawZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webcomix/package.nix b/pkgs/by-name/we/webcomix/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    rev = version;
> +    hash = "sha256-Y16+/9TnECMkppgI/BeAbTLWt0M4V/xn1+hM4ILp/+g=";
> +  };
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "poetry>=1.2.0" poetry-core \
> +      --replace-fail "poetry.masonry.api" "poetry.core.masonry.api" \
> +      --replace-fail 'pytest-rerunfailures = "^11.1.2"' 'pytest-rerunfailures = "14.0"'

I am not sure about accepting this one, it wont build without these lines.
