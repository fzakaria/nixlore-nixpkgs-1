From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quartus-prime-lite: misc. fixes and improvements
Date: Wed, 10 Apr 2024 06:35:22 +0000
Message-ID: <302931.rc1558921314@nixpkgs.nixlore.dev>
In-Reply-To: <302931.patch.60d843cf2e50@nixpkgs.nixlore.dev>
References: <302931@nixpkgs.nixlore.dev> <302931.patch.60d843cf2e50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302931#discussion_r1558921314
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/quartus-prime/quartus.nix b/pkgs/applications/editors/quartus-prime/quartus.nix
> @@ -41,40 +42,39 @@ let
> [...]
>      copyComponent = component: "cp ${component} $TEMP/${component.name}";
> -    # leaves enabled: quartus, questa_fse, devinfo
> +    # leaves enabled: quartus, devinfo
>      disabledComponents = [
>        "quartus_help"
>        "quartus_update"
> -      # not questa_fse
>        "questa_fe"

Shouldn't this line above ("questa_fe") be removed (since it's handled in the lib.optional line below)?
