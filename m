From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c99sh: init at 1.1.1
Date: Fri, 04 Jul 2025 17:06:56 +0000
Message-ID: <422311.rc2185800177@nixpkgs.nixlore.dev>
In-Reply-To: <422311.patch.f3c54e43babe@nixpkgs.nixlore.dev>
References: <422311@nixpkgs.nixlore.dev> <422311.patch.f3c54e43babe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422311#discussion_r2185800177
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c9/c99sh/package.nix b/pkgs/by-name/c9/c99sh/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir --parents $out/bin/
> +    cp --no-dereference c*sh $out/bin # c11sh and cxxsh
> +

```suggestion
    patsh -f $out/bin/c99sh -s ${builtins.storeDir} --path "$HOST_PATH"
    substituteInPlace $out/bin/c99sh \
      --replace-fail -cc -${lib.getBin cc}/bin/cc \
      --replace-fail -c++ -${lib.getBin cc}/bin/c++

```
The `patsh` call does the patching itself, and `substituteInPlace` fixes these lines: https://github.com/RhysU/c99sh/blob/f01d549c38878561d27bd1112ed49ccf7211a85c/c99sh#L198-L211
