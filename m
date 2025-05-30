From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scom: init at 1.0
Date: Fri, 30 May 2025 11:30:26 +0000
Message-ID: <412311.rc2115749439@nixpkgs.nixlore.dev>
In-Reply-To: <412311.patch.a953086c649a@nixpkgs.nixlore.dev>
References: <412311@nixpkgs.nixlore.dev> <412311.patch.a953086c649a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412311#discussion_r2115749439
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scom/package.nix b/pkgs/by-name/sc/scom/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "scom";
> +  version = "1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "crash-systems";
> +    repo = pname;

```suggestion
    repo = "scom";
```
Although it feel natural to link repository name to the package name, this is actually an anti-pattern, and can create some unwanted effects:
- #277994
