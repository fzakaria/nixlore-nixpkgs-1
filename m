From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] buildsupport/php: add default passthru.updateScript
Date: Thu, 09 May 2024 10:50:51 +0000
Message-ID: <310293.rc1595292732@nixpkgs.nixlore.dev>
In-Reply-To: <310293@nixpkgs.nixlore.dev>
References: <310293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310293#discussion_r1595292732
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/build-composer-project.nix b/pkgs/build-support/php/build-composer-project.nix
> @@ -89,6 +90,8 @@ let
>            composerStrictValidation = previousAttrs.composerStrictValidation or true;
>          });
>  
> +      passthru.updateScript = previousAttrs.passthru.updateScript or (if finalAttrs.composerRepository.composerLock == null then nix-update-script { } else null);

This will clobber `passthru` attribute – remember `{passthru.updateScript = …;}` is syntactic sugar for { passthru = { updateScript = …; }; }`.
