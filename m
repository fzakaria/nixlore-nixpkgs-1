From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] normaliz: init at 3.10.1
Date: Thu, 18 Jan 2024 09:27:08 +0000
Message-ID: <272530.rc1457160497@nixpkgs.nixlore.dev>
In-Reply-To: <272530.patch.dddcbfae8336@nixpkgs.nixlore.dev>
References: <272530@nixpkgs.nixlore.dev> <272530.patch.dddcbfae8336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272530#discussion_r1457160497
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/normaliz/package.nix b/pkgs/by-name/no/normaliz/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  version = "3.10.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "normaliz";
> +    repo = "normaliz";
> +    rev = "v${version}";
> +    hash = "sha256-nnSauTlS5R6wbaoGxR6HFacFYm5r4DAhoP9IVe4ajdc=";
> +  };

Consider using the `finalAttrs` pattern:

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "normaliz";
  version = "3.10.1";

  src = fetchFromGitHub {
    owner = "normaliz";
    repo = "normaliz";
    rev = "v${finalAttrs.version}";
    hash = "sha256-nnSauTlS5R6wbaoGxR6HFacFYm5r4DAhoP9IVe4ajdc=";
  };
```
