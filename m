From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dotnet-sdk: add more tests
Date: Mon, 04 Dec 2023 22:44:48 +0000
Message-ID: <267743.rc1414595484@nixpkgs.nixlore.dev>
In-Reply-To: <267743.patch.8e065e606ec4@nixpkgs.nixlore.dev>
References: <267743@nixpkgs.nixlore.dev> <267743.patch.8e065e606ec4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267743#discussion_r1414595484
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/dotnet/default.nix b/pkgs/test/dotnet/default.nix
> @@ -1,5 +1,35 @@
> [...]
> +        TargetFramework = "net${lib.versions.majorMinor (lib.getVersion sdk)}";
> +      }
> +    ) (sdks));
> +in
>  {
> -  project-references = callPackage ./project-references { };
> +  simple-build = dotnetTest {
> +    name = "simple-build";

Setting name here feels repetitive
