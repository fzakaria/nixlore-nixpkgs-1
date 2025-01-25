From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] echidna 2.2.6 + fix hevm on ghc98
Date: Sat, 25 Jan 2025 11:28:50 +0000
Message-ID: <376526.rc1929526453@nixpkgs.nixlore.dev>
In-Reply-To: <376526.patch.38c5d6a1a752@nixpkgs.nixlore.dev>
References: <376526@nixpkgs.nixlore.dev> <376526.patch.38c5d6a1a752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376526#discussion_r1929526453
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/echidna/package.nix b/pkgs/by-name/ec/echidna/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +    repo = "echidna";
> +    tag = "v${version}";
> +    sha256 = "sha256-5nzis7MXOqs0bhx2jrEexjZYZI2qY6D0D7AWO+SPs+A=";
> +  };
> +
> +  isExecutable = true;
> +
> +  libraryToolDepends = with haskellPackages; [

Not tied to either the library or the executable component.

```suggestion
  buildTools = with haskellPackages; [
```
