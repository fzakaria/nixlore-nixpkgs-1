From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symcc: init at 1.0-unstable-2024-07-16
Date: Sun, 27 Oct 2024 14:55:57 +0000
Message-ID: <351654.rc1818118215@nixpkgs.nixlore.dev>
In-Reply-To: <351654.patch.92dd7dbb617b@nixpkgs.nixlore.dev>
References: <351654@nixpkgs.nixlore.dev> <351654.patch.92dd7dbb617b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351654#discussion_r1818118215
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/symcc/package.nix b/pkgs/by-name/sy/symcc/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  '';
> +
> +  postInstall = ''
> +    cp SymCCRuntime-prefix/src/SymCCRuntime-build/libsymcc-rt.{a,so} $out/lib/
> +
> +    mkdir -p $out/bin/
> +    cp symcc $out/bin/
> +    cp sym++ $out/bin/

```suggestion
    install -Dm755 symcc sym++ -t $out/bin
```
