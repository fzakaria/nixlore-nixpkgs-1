From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gittuf: init at 0.3.0
Date: Sun, 04 Feb 2024 21:41:11 +0000
Message-ID: <285801.rc1477455113@nixpkgs.nixlore.dev>
In-Reply-To: <285801.rc1477431041@nixpkgs.nixlore.dev>
References: <285801@nixpkgs.nixlore.dev> <285801.rc1477431041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285801#discussion_r1477455113
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gittuf/package.nix b/pkgs/by-name/gi/gittuf/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-lECvgagcqBS+BVD296e6WjjSCA3vI0nfLzpLTi/7N0I=";
> +  };
> +
> +  vendorHash = "sha256-UKhXbZXKNtMnQe7sHBOmzzXGBHuDTYeZGKnteZirskA=";
> +
> +  doCheck = false;

This works for me:
```nixx
  nativeCheckInputs = [ git ];
  checkFlags = [ "-skip=TestLoadRepository" ];
```
Not sure why TestLoadRepository failed.
