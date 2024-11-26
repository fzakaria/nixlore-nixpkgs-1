From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootc: add composefs support
Date: Tue, 26 Nov 2024 04:14:32 +0000
Message-ID: <354498.rc1857744520@nixpkgs.nixlore.dev>
In-Reply-To: <354498.patch.0feebd4a7645@nixpkgs.nixlore.dev>
References: <354498@nixpkgs.nixlore.dev> <354498.patch.0feebd4a7645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354498#discussion_r1857744520
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/ostree/package.nix b/pkgs/by-name/os/ostree/package.nix
> @@ -97,6 +103,8 @@ in stdenv.mkDerivation rec {
>      "--with-systemdsystemgeneratordir=${placeholder "out"}/lib/systemd/system-generators"
>      "--enable-installed-tests"
>      "--with-ed25519-libsodium"
> +  ] ++ lib.optional withComposefs [

```suggestion
  ] ++ lib.optionals withComposefs [
```
