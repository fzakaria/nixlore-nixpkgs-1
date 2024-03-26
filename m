From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] validator-nu: fix version output and modernize package
Date: Tue, 26 Mar 2024 18:41:33 +0000
Message-ID: <299207.rc1539905066@nixpkgs.nixlore.dev>
In-Reply-To: <299207.patch.c4415d2272ec@nixpkgs.nixlore.dev>
References: <299207@nixpkgs.nixlore.dev> <299207.patch.c4415d2272ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299207#discussion_r1539905066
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

The version number contains `.`, which matches any character when reinterpreted as a regex.

```suggestion
    "$out/bin/vnu" --version | grep -Fx '${finalAttrs.version}'
```
