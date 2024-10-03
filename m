From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keyguard: init at 1.6.0
Date: Thu, 03 Oct 2024 16:11:35 +0000
Message-ID: <345032.rc1786496643@nixpkgs.nixlore.dev>
In-Reply-To: <345032.patch.b1153d37e246@nixpkgs.nixlore.dev>
References: <345032@nixpkgs.nixlore.dev> <345032.patch.b1153d37e246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345032#discussion_r1786496643
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keyguard/package.nix b/pkgs/by-name/ke/keyguard/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  inherit
> +    pname
> +    version
> +    src
> +    gradleBuildTask
> +    gradleUpdateTask
> +    ;

```suggestion
}:
let
  gradleBuildTask = ":desktopApp:packageDeb";
  gradleUpdateTask = gradleBuildTask;

in
stdenv.mkDerivation (finalAttrs: {
  pname = "keyguard";
  version = "1.6.0";

  src = fetchFromGitHub {
    owner = "AChep";
    repo = "keyguard-app";
    rev = "16e02dee823184058d43a706ed6a34d03e29680b";
    hash = "sha256-jiQnLMGUdM2UcW4c/zz2XqEVix5B68wEvpPtVAnVfEI=";
  };

  inherit gradleBuildTask gradleUpdateTask;
```
