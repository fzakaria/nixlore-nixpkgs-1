From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] validator-nu: fix version output and modernize package
Date: Tue, 26 Mar 2024 19:21:44 +0000
Message-ID: <299207.rc1539968475@nixpkgs.nixlore.dev>
In-Reply-To: <299207.rc1539905066@nixpkgs.nixlore.dev>
References: <299207@nixpkgs.nixlore.dev> <299207.rc1539905066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299207#discussion_r1539968475
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/validator-nu/default.nix b/pkgs/tools/text/validator-nu/default.nix
> @@ -40,29 +40,44 @@ let
> [...]
>        --add-flags "-jar '$out/share/java/vnu.jar'"
> +
> +    runHook postInstall
> +  '';
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/vnu --version | grep ${finalAttrs.version}

Thanks for the added context, @andersk, I've made the changes you suggested and threw in grep's `-q` option for good measure…
