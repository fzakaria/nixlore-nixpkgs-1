From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soundalike: init at 0.1.2
Date: Thu, 13 Mar 2025 18:02:10 +0000
Message-ID: <388332.rc1994066963@nixpkgs.nixlore.dev>
In-Reply-To: <388332.patch.bd9ebda4bf20@nixpkgs.nixlore.dev>
References: <388332@nixpkgs.nixlore.dev> <388332.patch.bd9ebda4bf20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388332#discussion_r1994066963
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soundalike/package.nix b/pkgs/by-name/so/soundalike/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  vendorHash = "sha256-7hRezOBcjB2wsx/SwV519wg3Azh+0kHMcAoc9aYPM3A=";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ chromaprint ];
> +
> +  doCheck = true;
> +  checkFlags = [
> +    "-skip=TestMain_Scan|TestMain_Compare"

It can be helpful to add a comment on why these tests need to be disabled, for example because they require network connectivity or have some dependency that is not (yet) packaged.
