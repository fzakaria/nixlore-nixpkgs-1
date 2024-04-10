From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valkey: init at 7.2.5
Date: Wed, 10 Apr 2024 23:45:30 +0000
Message-ID: <302935.rc1560173822@nixpkgs.nixlore.dev>
In-Reply-To: <302935.patch.24d05b48033c@nixpkgs.nixlore.dev>
References: <302935@nixpkgs.nixlore.dev> <302935.patch.24d05b48033c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302935#discussion_r1560173822
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "valkey-io";
> +    repo = "valkey";
> +    rev = finalAttrs.version;
> +    hash = "sha256-KH3cCvveH8VyOlc6brAAQ8bleMUJB5uMn6O2mf/HCxc=";
> +  };
> +
> +  patches = [] ++ lib.optionals useSystemJemalloc [./use_system_jemalloc.patch];

```suggestion
  patches = lib.optional useSystemJemalloc ./use_system_jemalloc.patch;
```
