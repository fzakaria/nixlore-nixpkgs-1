From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nh: allow nix-output-monitor to be optional
Date: Fri, 23 May 2025 07:25:33 +0000
Message-ID: <405648.rc2103980277@nixpkgs.nixlore.dev>
In-Reply-To: <405648.patch.13de0db6b8c2@nixpkgs.nixlore.dev>
References: <405648@nixpkgs.nixlore.dev> <405648.patch.13de0db6b8c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405648#discussion_r2103980277
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
> @@ -7,14 +7,14 @@
> [...]
>    nvd,
> -  nix-output-monitor,
> +  # Make optional as nom is AGPL. This mirrors nix-community/nh/package.nix
> +  use-nom ? true,
> +  nix-output-monitor ? null,
>    buildPackages,
>  }:
> +assert use-nom -> nix-output-monitor != null;

I am not sure why this is set to null?
```suggestion
  use-nom ? true,
  nix-output-monitor,
  buildPackages,
}:
```

just this would not leave nom in the closure if use-nom is false.
