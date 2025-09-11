From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cloudflare-ddns: init at 1.15.1
Date: Thu, 11 Sep 2025 19:31:43 +0000
Message-ID: <394668.rc2342139598@nixpkgs.nixlore.dev>
In-Reply-To: <394668.patch.4b567a39f115@nixpkgs.nixlore.dev>
References: <394668@nixpkgs.nixlore.dev> <394668.patch.4b567a39f115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394668#discussion_r2342139598
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudflare-ddns/package.nix b/pkgs/by-name/cl/cloudflare-ddns/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "1.15.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "favonia";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-/806eUsuWhiCnvO1DasPW2xVFYYxnmki3KIDre7gjrg=";
> +  };

1. rec -> finalAttrs
2. Please just write the repo name to make the repo names independent from the package name.
3. rev -> tag

```suggestion
buildGoModule (finalAttrs: {
  pname = "cloudflare-ddns";
  version = "1.15.1";

  src = fetchFromGitHub {
    owner = "favonia";
    repo = "cloudflare-ddns;
    tag = "v${finalAttrs.version}";
    hash = "sha256-/806eUsuWhiCnvO1DasPW2xVFYYxnmki3KIDre7gjrg=";
  };
```
