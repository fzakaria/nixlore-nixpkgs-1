From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] airwin2rack: init at 2.13.0
Date: Fri, 24 Jan 2025 19:02:07 +0000
Message-ID: <371759.rc1929118378@nixpkgs.nixlore.dev>
In-Reply-To: <371759.patch.3522a939572a@nixpkgs.nixlore.dev>
References: <371759@nixpkgs.nixlore.dev> <371759.patch.3522a939572a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371759#discussion_r1929118378
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airwin2rack/package.nix b/pkgs/by-name/ai/airwin2rack/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +    rev = "4f33b4930b6af806018c009f0f24b3a50808af99";
> +    hash = "sha256-M+T7ll3Ap6VIP5ub+kfEKwT2RW2IxxY4wUPRQKFIotk=";
> +    fetchSubmodules = true;
> +  };
> +
> +  vcvRackSdk = if enableVCVRack then (srcOnly pkgs.vcv-rack) else null;
> +  pname = "airwin2rack";
> +  version = "2.13.0";

There's no version 2.13.0 upstream, as far as I can tell.

If this is meant to be some development version past 2.12.0, it ought to be
```suggestion
  version = "2.12.0-unstable-2024-12-22";
```

I would recommend using a stable version though, as `fetchgit` has inherent limitations when it comes to fetching by commit hash (as opposed to tag or other ref)
