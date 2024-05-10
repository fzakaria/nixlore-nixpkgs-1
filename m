From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop: fix app icon
Date: Fri, 10 May 2024 15:13:22 +0000
Message-ID: <310587.rc1596883753@nixpkgs.nixlore.dev>
In-Reply-To: <310587.patch.af0b24c83863@nixpkgs.nixlore.dev>
References: <310587@nixpkgs.nixlore.dev> <310587.patch.af0b24c83863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310587#discussion_r1596883753
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix
> @@ -158,7 +158,8 @@ stdenv.mkDerivation rec {
>  
>      # Fix the desktop link
>      substituteInPlace $out/share/applications/${pname}.desktop \
> -      --replace "/opt/${dir}/${pname}" $out/bin/${pname}
> +      --replace "/opt/${dir}/${pname}" $out/bin/${pname} \
> +      --replace "StartupWMClass=Signal" "StartupWMClass=signal"

```suggestion
      --replace-fail "StartupWMClass=Signal" "StartupWMClass=signal"
```
--replace is deprecated by now, superceded by -fail/-warn/-quiet variants
