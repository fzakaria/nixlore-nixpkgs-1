From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] roc: init at alpha3
Date: Wed, 05 Mar 2025 17:07:29 +0000
Message-ID: <387308.rc1981831313@nixpkgs.nixlore.dev>
In-Reply-To: <387308.patch.f0dc3caaa43a@nixpkgs.nixlore.dev>
References: <387308@nixpkgs.nixlore.dev> <387308.patch.f0dc3caaa43a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387308#discussion_r1981831313
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roc/package.nix b/pkgs/by-name/ro/roc/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    libffi
> +    libxml2
> +    llvmPackages.clang
> +    llvmPackages.llvm.dev
> +    makeWrapper # necessary for wrapProgram in postInstall

```suggestion
    makeWrapper
```
This behaviour is already [defined in the manual](https://nixos.org/manual/nixpkgs/unstable/#fun-makeWrapper), so the comment is superfluous. Any reason not to use `makeBinaryWrapper` here?
