From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firefox: fix use of listToAttrs
Date: Fri, 17 May 2024 07:57:32 +0000
Message-ID: <312144.rc1604511777@nixpkgs.nixlore.dev>
In-Reply-To: <312144.rc1603938770@nixpkgs.nixlore.dev>
References: <312144@nixpkgs.nixlore.dev> <312144.rc1603938770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312144#discussion_r1604511777
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
> @@ -287,7 +287,7 @@ in
>          (_: value: { Value = value; Status = cfg.preferencesStatus; })
>          cfg.preferences);
>        ExtensionSettings = builtins.listToAttrs (builtins.map
> -        (lang: builtins.nameValuePair
> +        (lang: lib.attrsets.nameValuePair

Should I open another PR?

Should I also add this to tests as 
```diff
diff --git a/nixos/tests/firefox.nix b/nixos/tests/firefox.nix
index 6418e029f80d..bd479d081f3b 100644
--- a/nixos/tests/firefox.nix
+++ b/nixos/tests/firefox.nix
@@ -16,6 +16,7 @@ import ./make-test-python.nix ({ lib, pkgs, firefoxPackage, ... }:
         enable = true;
         preferences."media.autoplay.default" = 0;
         package = firefoxPackage;
+        languagePacks = [ "de" ];
       };

       # Create a virtual sound device, with mixing
