From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thrive: init at 1.6.0
Date: Mon, 08 Jun 2026 17:46:28 +0000
Message-ID: <521762.rc3375247004@nixpkgs.nixlore.dev>
In-Reply-To: <521762.rc3369301622@nixpkgs.nixlore.dev>
References: <521762@nixpkgs.nixlore.dev> <521762.rc3369301622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521762#discussion_r3375247004
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260608174628.PqsSG7fmAF5r9e4dCXdJuqVBQ2GYtiAkGgeLNh9ihUg@z>

> diff --git a/pkgs/by-name/th/thrive/package.nix b/pkgs/by-name/th/thrive/package.nix
> @@ -0,0 +1,271 @@
> [...]
> +    if !stdenv.hostPlatform.isLinux then
> +      ""
> +    else if stdenv.hostPlatform.isx86_64 then
> +      "x86_64"
> +    else if stdenv.hostPlatform.isAarch64 then
> +      "arm64"
> +    else
> +      throw "thrive: unsupported Linux architecture (${stdenv.hostPlatform.system})";

It is rather confusing, it WOULD be some variant of a linux system if it falls through -- but it's really the same.
