From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox, thunderbird: enable wrapped derivations for darwin
Date: Mon, 24 Feb 2025 00:31:47 +0000
Message-ID: <377863.rc1966946988@nixpkgs.nixlore.dev>
In-Reply-To: <377863.patch.e04cba723699@nixpkgs.nixlore.dev>
References: <377863@nixpkgs.nixlore.dev> <377863.patch.e04cba723699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377863#discussion_r1966946988
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -279,10 +279,18 @@ let
>          ''ln -sfLt ''${MOZ_HOME:-~/.mozilla}/native-messaging-hosts ${ext}/lib/mozilla/native-messaging-hosts/*''
>        ]) allNativeMessagingHosts);
>  
> -      buildCommand = ''
> -        if [ ! -x "${browser}/bin/${applicationName}" ]
> +      buildCommand = let
> +        appPath = "Applications/${browser.passthru.applicationName}.app";

```suggestion
        appPath = "Applications/${browser.applicationName}.app";
```
