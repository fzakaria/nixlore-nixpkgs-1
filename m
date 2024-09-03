From: "d-brasher" <d-brasher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bleep: init at 0.0.7
Date: Tue, 03 Sep 2024 15:00:36 +0000
Message-ID: <321599.rc1742228119@nixpkgs.nixlore.dev>
In-Reply-To: <321599.patch.0aded5b759aa@nixpkgs.nixlore.dev>
References: <321599@nixpkgs.nixlore.dev> <321599.patch.0aded5b759aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321599#discussion_r1742228119
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bleep/package.nix b/pkgs/by-name/bl/bleep/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  nativeBuildInputs = [
> +    installShellFiles
> +    makeWrapper
> +  ] ++ lib.optional stdenv.isLinux autoPatchelfHook;
> +
> +  buildInputs = [
> +    zlib
> +    stdenv.cc.cc

Not sure why you used `stdenvNoCC` and then explicitely added `stdenv.cc.cc` even if it does not appear to be needed at all.

```suggestion
```

Also I'd change every reference to `stdenv` to `stdenvNoCC` and drop `stdenv` entirely.
