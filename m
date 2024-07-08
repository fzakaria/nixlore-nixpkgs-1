From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inko: init at 0.15.0 & ivm: init at 0.5.0
Date: Mon, 08 Jul 2024 07:30:59 +0000
Message-ID: <325089.rc1668128559@nixpkgs.nixlore.dev>
In-Reply-To: <325089.patch.bd3215c582ff@nixpkgs.nixlore.dev>
References: <325089@nixpkgs.nixlore.dev> <325089.patch.bd3215c582ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325089#discussion_r1668128559
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iv/ivm/package.nix b/pkgs/by-name/iv/ivm/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ];
> +
> +  fixupPhase = ''
> +    runHook preFixup
> +
> +    wrapProgram $out/bin/ivm \
> +      --prefix PATH : ${lib.makeBinPath [ cargo llvm_16.dev stdenv.cc ]} \
> +      --prefix LIBRARY_PATH : ${lib.makeLibraryPath [

```suggestion
      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
```

? Not sure
