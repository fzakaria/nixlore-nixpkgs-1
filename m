From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] envision: add tests and missing dependencies
Date: Mon, 23 Dec 2024 18:28:57 +0000
Message-ID: <367711.rc1896020827@nixpkgs.nixlore.dev>
In-Reply-To: <367711.patch.e5f1e3733729@nixpkgs.nixlore.dev>
References: <367711@nixpkgs.nixlore.dev> <367711.patch.e5f1e3733729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367711#discussion_r1896020827
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/envision-unwrapped/package.nix b/pkgs/by-name/en/envision-unwrapped/package.nix
> @@ -81,7 +96,23 @@ stdenv.mkDerivation (finalAttrs: {
>        --prefix PATH : "${lib.makeBinPath [ gdb ]}"
>    '';
>  
> -  passthru.updateScript = nix-update-script { };
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests = {
> +      version = testers.testVersion {

Can you test with this?

https://nixos.org/manual/nixpkgs/stable/#versioncheckhook

That way this test will always run on package build time
