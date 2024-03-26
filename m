From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] validator-nu: fix version output and modernize package
Date: Tue, 26 Mar 2024 19:14:48 +0000
Message-ID: <299207.rc1539959160@nixpkgs.nixlore.dev>
In-Reply-To: <299207.rc1539905066@nixpkgs.nixlore.dev>
References: <299207@nixpkgs.nixlore.dev> <299207.rc1539905066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299207#discussion_r1539959160
X-GitHub-Login: andersk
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

Using correct shell quoting everywhere is simpler, easier, and more correct than trying to reason about exactly where it’s strictly necessary. I wouldn’t complain about it in other people’s nixpkgs code if it were my only comment, but yeah, in my own suggestion for my own package I’m going to hold myself to that standard.
