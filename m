From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfaketime: run tests
Date: Tue, 27 May 2025 21:03:39 +0000
Message-ID: <411442.rc2110251945@nixpkgs.nixlore.dev>
In-Reply-To: <411442.rc2110180897@nixpkgs.nixlore.dev>
References: <411442@nixpkgs.nixlore.dev> <411442.rc2110180897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411442#discussion_r2110251945
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfaketime/package.nix b/pkgs/by-name/li/libfaketime/package.nix
> @@ -53,6 +53,8 @@ stdenv.mkDerivation rec {
>  
>    nativeCheckInputs = [ perl ];
>  
> +  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;

Ok. I wondered which to chose, and based my decision on the [implementation](https://github.com/NixOS/nixpkgs/blob/4cd629844390bf83a9858e469e9ad28d866644fa/pkgs/stdenv/generic/make-derivation.nix#L338-L340). But it's easy to change later if needed. I'll update to the simple form.
