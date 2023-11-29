From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-cts: 1.3.7.0 -> 1.3.7.2
Date: Wed, 29 Nov 2023 16:37:45 +0000
Message-ID: <270906.rc1409577286@nixpkgs.nixlore.dev>
In-Reply-To: <270906.rc1409546310@nixpkgs.nixlore.dev>
References: <270906@nixpkgs.nixlore.dev> <270906.rc1409546310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270906#discussion_r1409577286
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vulkan-cts/default.nix b/pkgs/tools/graphics/vulkan-cts/default.nix
> @@ -104,6 +106,10 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    passthru.updateScript = ./update.sh;
> +  passthru.tests.lavapipe = runCommand "vulkan-cts-tests-lavapipe" { nativeBuildInputs = [ finalAttrs.finalPackage ]; } ''
> +    VK_ICD_FILENAMES=${mesa.drivers}/share/vulkan/icd.d/lvp_icd.x86_64.json deqp-vk -n dEQP-VK.api.smoke.triangle

Now using a `*` with some weird bash because `export` does not expand wildcards.
