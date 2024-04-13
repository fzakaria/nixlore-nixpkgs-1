From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] validator-nu: fix version output and modernize package
Date: Sat, 13 Apr 2024 19:38:53 +0000
Message-ID: <299207.rc1564216183@nixpkgs.nixlore.dev>
In-Reply-To: <299207.rc1564086482@nixpkgs.nixlore.dev>
References: <299207@nixpkgs.nixlore.dev> <299207.rc1564086482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299207#discussion_r1564216183
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/validator-nu/default.nix b/pkgs/tools/text/validator-nu/default.nix
> @@ -40,29 +40,44 @@ let
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    "$out/bin/vnu" --version | grep -Fqx '${finalAttrs.version}'
>    '';

Sure thing, @NickCao, thanks for the suggestion 🙏
Are the latest changes what you had in mind?
