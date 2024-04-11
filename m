From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Discover-overlay: init at 0.7.0
Date: Thu, 11 Apr 2024 15:26:49 +0000
Message-ID: <295938.rc1561219935@nixpkgs.nixlore.dev>
In-Reply-To: <295938.patch.21c9e6650e60@nixpkgs.nixlore.dev>
References: <295938@nixpkgs.nixlore.dev> <295938.patch.21c9e6650e60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295938#discussion_r1561219935
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/discover-overlay/package.nix b/pkgs/by-name/di/discover-overlay/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "discover-overlay";
> +  version = "0.7.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "trigg";
> +    repo = "Discover";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```

prevents confusion if an identically-named branch appears
