From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] newlisp: init at 10.7.5
Date: Tue, 29 Oct 2024 04:26:19 +0000
Message-ID: <326778.rc1820064919@nixpkgs.nixlore.dev>
In-Reply-To: <326778.rc1819650690@nixpkgs.nixlore.dev>
References: <326778@nixpkgs.nixlore.dev> <326778.rc1819650690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326778#discussion_r1820064919
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/newlisp/package.nix b/pkgs/by-name/ne/newlisp/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "newlisp";
> +  version = "10.7.5";
> +
> +  src = fetchurl {
> +    url = "https://www.newlisp.org/downloads/newlisp-${finalAttrs.version}.tgz";

I do this just for reusing the `version` while keeping the scope clean (unlike the rough `rec`). Never thought about someone overriding `version` only. 😶
