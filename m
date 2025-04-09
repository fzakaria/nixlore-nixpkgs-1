From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] helm-sops: init at 20250205-1
Date: Wed, 09 Apr 2025 00:06:10 +0000
Message-ID: <392643.rc2034190616@nixpkgs.nixlore.dev>
In-Reply-To: <392643.rc2030003895@nixpkgs.nixlore.dev>
References: <392643@nixpkgs.nixlore.dev> <392643.rc2030003895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392643#discussion_r2034190616
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helm-sops/package.nix b/pkgs/by-name/he/helm-sops/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "helm-sops";
> +  version = "20250205-1";
> +  src = fetchFromGitHub {
> +    owner = "camptocamp";
> +    repo = "helm-sops";
> +    rev = "20250205-1";

```suggestion
    tag = version;
```
since the attrset is recursive you can reference it from inside of it.

There has also been a movement towards using `tag` instead of `rev` if you are keying off a git tag
