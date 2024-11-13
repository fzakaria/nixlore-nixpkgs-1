From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] versitygw: init a 1.0.8
Date: Wed, 13 Nov 2024 02:28:39 +0000
Message-ID: <355413.rc1839285960@nixpkgs.nixlore.dev>
In-Reply-To: <355413.patch.6c69ff0fec26@nixpkgs.nixlore.dev>
References: <355413@nixpkgs.nixlore.dev> <355413.patch.6c69ff0fec26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355413#discussion_r1839285960
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/versitygw/package.nix b/pkgs/by-name/ve/versitygw/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = "versitygw";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-hrGPHl8vfLsL1JMcaU+RAQj6CaBJKsW+Q2AGCbgYUSA=";
> +  };
> +
> +  vendorHash = "sha256-zZufxxZZ5Lfr0vWcygXdiRK+bhUr/+MFk4ajJGz5TMI=";
> +
> +  doCheck = false;

Why? Add reason such as

```suggestion
  doCheck = false; # Require access to online S3 service
```

```suggestion
  doCheck = false; # Require binding to privileged ports
```

Note that you should prefer partially skipping tests whenever possible, see https://nixos.org/manual/nixpkgs/unstable/#ssec-skip-go-tests
