From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemminx: use minimal jre
Date: Wed, 17 Jul 2024 14:22:15 +0000
Message-ID: <327497.rc1681149172@nixpkgs.nixlore.dev>
In-Reply-To: <327497.rc1678844143@nixpkgs.nixlore.dev>
References: <327497@nixpkgs.nixlore.dev> <327497.rc1678844143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327497#discussion_r1681149172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lemminx/package.nix b/pkgs/by-name/le/lemminx/package.nix
> @@ -2,11 +2,22 @@
> [...]
> +let
> +  jre = jre_minimal.override {
> +    modules = [
> +      "java.base"
> +      "java.logging"
> +      "java.xml"
> +    ];
> +    jdk = jre_headless;

> I was always talking about the confusing fact that you built a custom jre with another jre.

There is how the jre_minimal function works. see https://github.com/NixOS/nixpkgs/blob/60de3306b0170a11da90e23207baa2eda27b7fc3/doc/languages-frameworks/java.section.md#:~:text=modules%20parameter%20on-,jre_minimal,-to%20build%20a


> Usually you build a custom jre with a jdk.

We are not building a custom jre/jdk. We just collect the modules with jmods here https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/openjdk/jre.nix#L24

And jre/jdk since java 9 is the same. See the comment at https://github.com/NixOS/nixpkgs/blob/7edc243443b44444eba596557de03ee52beca2eb/pkgs/top-level/all-packages.nix#L15911-L15919

And as we are just clearing up questions at this point and not even discuss the code changes.
