From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xenia-canary: init at 0-unstable-2025-06-07
Date: Mon, 09 Jun 2025 07:19:52 +0000
Message-ID: <415209.rc2135184797@nixpkgs.nixlore.dev>
In-Reply-To: <415209.patch.5616ef6f54ea@nixpkgs.nixlore.dev>
References: <415209@nixpkgs.nixlore.dev> <415209.patch.5616ef6f54ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415209#discussion_r2135184797
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xenia-canary/package.nix b/pkgs/by-name/xe/xenia-canary/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "xenia-canary";
> +    repo = "xenia-canary";
> +    fetchSubmodules = true;
> +    rev = version;
> +    hash = "sha256-88GHKXURfN8vaVNN7wKn562b6FvsIm/sTcUgtuhvVxM=";
> +  };
> +

add

```
passthru.updateScript = unstableGitUpdater { };
```

so r-ryantm will track latest commits and open PRs for you
