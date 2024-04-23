From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcachefs-tools: 1.4.1 -> 1.7.0
Date: Tue, 23 Apr 2024 17:48:46 +0000
Message-ID: <304761.rc1576657716@nixpkgs.nixlore.dev>
In-Reply-To: <304761.rc1576635900@nixpkgs.nixlore.dev>
References: <304761@nixpkgs.nixlore.dev> <304761.rc1576635900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304761#discussion_r1576657716
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
> @@ -65,20 +57,27 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    src = finalAttrs.src;
> +    hash = "sha256-RsRz/nb8L+pL1U4l6RnvqeDFddPvcBFH4wdV7G60pxA=";
> +  };
>  
>    makeFlags = [
> -    "PREFIX=${placeholder "out"}"
> +    "DESTDIR=${placeholder "out"}"
> +    "PREFIX="

So a solution for this would be adding autotools to inputs and then using `installFlags = [ "localstatedir=${placeholder "out"}/var" ]; ` ?

I have not encountered any issues during normal usage with the new binary though.
