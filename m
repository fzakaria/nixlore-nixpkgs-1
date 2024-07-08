From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inko: init at 0.15.0 & ivm: init at 0.5.0
Date: Mon, 08 Jul 2024 07:30:10 +0000
Message-ID: <325089.rc1668127612@nixpkgs.nixlore.dev>
In-Reply-To: <325089.patch.a38953fa13fc@nixpkgs.nixlore.dev>
References: <325089@nixpkgs.nixlore.dev> <325089.patch.a38953fa13fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325089#discussion_r1668127612
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inko/package.nix b/pkgs/by-name/in/inko/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    llvm_16
> +    makeWrapper
> +  ];
> +
> +  preBuild = ''
> +    export INKO_STD=$out/lib

Can be written in:
```nix
env = {
  INKO_STD="${placeholder "out"}/lib";
  INKO_RT="${placeholder "out"}"/lib/runtime";
};
```
