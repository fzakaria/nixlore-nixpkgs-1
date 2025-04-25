From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensta: init at 0-unstable-2025-04-24
Date: Fri, 25 Apr 2025 09:59:52 +0000
Message-ID: <401446.rc2059942428@nixpkgs.nixlore.dev>
In-Reply-To: <401446.patch.505b0253a1de@nixpkgs.nixlore.dev>
References: <401446@nixpkgs.nixlore.dev> <401446.patch.505b0253a1de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401446#discussion_r2059942428
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensta/package.nix b/pkgs/by-name/op/opensta/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pname = "opensta";
> +  version = "0-unstable-2025-04-24";
> +
> +  src = fetchFromGitHub {
> +    owner = "parallaxsw";
> +    repo = "OpenSTA";
> +    rev = "cba0cf5cc43f5ba484bfe8e80f137a6d71dff56e";
> +    sha256 = "1v8xicv5syp3x6gn5f2rdn9rdg9pj6x60qdkdik8izzc25s2cjac";

Prefer the `hash` attribute with a modern SRI hash. You can use `nix hash to-sri --type sha256 1v8xicv5syp3x6gn5f2rdn9rdg9pj6x60qdkdik8izzc25s2cjac` to convert an old‐style hash into the new form.

```suggestion
    hash = "sha256-TEkmdBHs/4hmbLNhYLqRN72Wk21ZuGKf6eN6XTaLHe0=";
```
