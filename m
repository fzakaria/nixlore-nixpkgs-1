From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk22: add updateScript
Date: Thu, 02 May 2024 09:47:35 +0000
Message-ID: <306616.rc1587359286@nixpkgs.nixlore.dev>
In-Reply-To: <306616.rc1586767205@nixpkgs.nixlore.dev>
References: <306616@nixpkgs.nixlore.dev> <306616.rc1586767205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306616#discussion_r1587359286
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
> @@ -226,7 +226,7 @@ in {
>        ../development/compilers/openjdk/22.nix
>        ../development/compilers/zulu/22.nix
>        {
> -        openjdk22-bootstrap = temurin-bin.jdk-21;
> +        jdk-bootstrap = temurin-bin.jdk-21;

Probably I should have done it on a following PR. 
The main reason is to unify the arguments to `mkOpenJdk` and create a more generic function in the future. There is a lot of duplication between the 22.nix, 21.nix, etc. files. 

It also makes it more consistent with the openjfx argument. In my opinion, we should do this:

```nix
    openjdk22 = mkOpenjdk
      {
        jdk-bootstrap = temurin-bin.jdk-21;
        openjfx = openjfx22;
      };

```

or this:

```nix
    openjdk22 = mkOpenjdk
      {
        openjdk22-bootstrap = temurin-bin.jdk-21;
        openjdk22-openjfx = openjfx22;
      };
```
