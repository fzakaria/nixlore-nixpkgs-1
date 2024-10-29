From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ecsk: init at 0.9.3
Date: Tue, 29 Oct 2024 07:33:04 +0000
Message-ID: <351894.rc1820253808@nixpkgs.nixlore.dev>
In-Reply-To: <351894.patch.bca5688b013f@nixpkgs.nixlore.dev>
References: <351894@nixpkgs.nixlore.dev> <351894.patch.bca5688b013f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351894#discussion_r1820253808
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/ecsk/package.nix b/pkgs/by-name/ec/ecsk/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = "0.9.3";
> +
> +  src = fetchgit {
> +    url = "https://github.com/yukiarrr/ecsk.git";
> +    rev = "v${version}";
> +    sha256 = "sha256-1nrV7NslOIXQDHsc7c5YfaWhoJ8kfkEQseoVVeENrHM=";
> +    fetchSubmodules = true;
> +  };

```suggestion
  src = fetchFromGitHub {
    owner = "yukiarrr";
    repo = "ecsk";
    rev = "refs/tags/v${version}";
    hash = "";
    fetchSubmodules = true;
  };
```

refetch hash.
