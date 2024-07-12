From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passExtensions.pass-audit: fix python3.12 compat
Date: Fri, 12 Jul 2024 08:59:04 +0000
Message-ID: <325236.rc1675547553@nixpkgs.nixlore.dev>
In-Reply-To: <325236.rc1675436159@nixpkgs.nixlore.dev>
References: <325236@nixpkgs.nixlore.dev> <325236.rc1675436159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325236#discussion_r1675547553
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/extensions/audit/default.nix b/pkgs/tools/security/pass/extensions/audit/default.nix
> @@ -34,7 +26,7 @@ pythonPackages.buildPythonApplication rec {
>  
>    postPatch = ''
>      substituteInPlace audit.bash \
> -      --replace-fail 'python3' "${pythonEnv.interpreter}"
> +      --replace python3 "${lib.getExe python3}"

eh, `--replace` is so deep in my muscle memory, it will take me a while to get rid of that ;-)

Thanks!
