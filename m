From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] validator-nu: fix version output and modernize package
Date: Tue, 26 Mar 2024 18:56:45 +0000
Message-ID: <299207.rc1539934227@nixpkgs.nixlore.dev>
In-Reply-To: <299207.rc1539905066@nixpkgs.nixlore.dev>
References: <299207@nixpkgs.nixlore.dev> <299207.rc1539905066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299207#discussion_r1539934227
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

Thanks for the review and suggestion, @andersk, great catch.
What's the motivation for quoting the binary path? Is there a possibility `$out` contains characters interpreted by the shell if not escaped, e.g. blank space? I'd expect it to be something along the lines of `/nix/store/*validator-nu`, that said I'm wondering how nix behaves when doing a `nix build` and the current working directory contains a blank space 🤔
