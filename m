From: "shad0wcrawl3r" <shad0wcrawl3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoho-mail: init
Date: Mon, 04 Mar 2024 15:04:14 +0000
Message-ID: <291451.rc1511311318@nixpkgs.nixlore.dev>
In-Reply-To: <291451.patch.3581a17928b0@nixpkgs.nixlore.dev>
References: <291451@nixpkgs.nixlore.dev> <291451.patch.3581a17928b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291451#discussion_r1511311318
X-GitHub-Login: shad0wcrawl3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoho-mail/package.nix b/pkgs/by-name/zo/zoho-mail/package.nix
> @@ -0,0 +1,22 @@
> +{ lib
> +, appimageTools
> +, fetchurl
> +
> +}:

```
inherit (stdenv.hostPlatform) system;
throwSystem = throw "Unsupported system: ${system}";
suffix = {
  x86_64-linux = "linux_x86_64.AppImage";
}.${system} or throwSystem;
```
This can be used to explicitly stop builds for systems other than ` x86_64-linux`
