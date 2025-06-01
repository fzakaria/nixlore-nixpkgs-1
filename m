From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pushlog: init at 0.3.1 (pkg+module)
Date: Sun, 01 Jun 2025 09:51:12 +0000
Message-ID: <412677.rc2118952310@nixpkgs.nixlore.dev>
In-Reply-To: <412677.patch.919582465b96@nixpkgs.nixlore.dev>
References: <412677@nixpkgs.nixlore.dev> <412677.patch.919582465b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412677#discussion_r2118952310
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pushlog/package.nix b/pkgs/by-name/pu/pushlog/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  version = "0.3.1";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "serpent213";
> +    repo = "pushlog";
> +    rev = "v${version}";
> +    sha256 = "sha256:1cfag0vfi07vnww5sls630xqc41rnyaqzrabia0fwhiill3k6dfm";

SHA256 hashes like these are deprecated. Use the hash attribute to get a "new-style" SRI hash ([`nix hash convert`](https://nix.dev/manual/nix/2.28/command-ref/new-cli/nix3-hash-convert) also does the job)

```suggestion
    hash = "...";
```
