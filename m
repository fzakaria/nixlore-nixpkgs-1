From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update WasabiWallet v2.0.8.1 -> v2.5.1
Date: Fri, 11 Apr 2025 17:31:48 +0000
Message-ID: <395909.rc2040003305@nixpkgs.nixlore.dev>
In-Reply-To: <395909.patch.e1e6d98ddb6d@nixpkgs.nixlore.dev>
References: <395909@nixpkgs.nixlore.dev> <395909.patch.e1e6d98ddb6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395909#discussion_r2040003305
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wasabiwallet/package.nix b/pkgs/by-name/wa/wasabiwallet/package.nix
> @@ -58,13 +58,13 @@ stdenv.mkDerivation rec {
>  
>    installPhase = ''
>      mkdir -p $out/opt/${pname} $out/bin $out/share/applications
> -    cp -Rv . $out/opt/${pname}
> +    cp -Rv ./runner/work/WalletWasabi/WalletWasabi/build/linux-x64/* $out/opt/${pname}

shouldn't this include the "home" path element?

```suggestion
    cp -Rv ./home/runner/work/WalletWasabi/WalletWasabi/build/linux-x64/* $out/opt/${pname}
```

also this feels like an upstream packaging error ... can you include a comment that says this is a upstream packaging error and that the path will probably be fixed in the upcoming release?
