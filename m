From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonup-rs: init at 0.9.0
Date: Thu, 05 Jun 2025 00:54:12 +0000
Message-ID: <412257.rc2127745092@nixpkgs.nixlore.dev>
In-Reply-To: <412257.patch.e5854a628897@nixpkgs.nixlore.dev>
References: <412257@nixpkgs.nixlore.dev> <412257.patch.e5854a628897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412257#discussion_r2127745092
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protonup-rs/package.nix b/pkgs/by-name/pr/protonup-rs/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  version = "0.9.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "auyer";
> +    repo = "Protonup-rs";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-wD0R1aVYcLwTg21k3fHu+asTjYq9vI0X9GzyVg5yAvw=";
> +  };

```suggestion
  src = fetchCrate {
    inherit (finalAttrs) pname version;
    hash = "sha256-OVdoXe83lH6wjYb36tT4P3sG1w6NdWhRYC0L3v8USs4=";
  };
```
