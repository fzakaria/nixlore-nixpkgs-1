From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ant: use upstream launcher script
Date: Thu, 06 Mar 2025 02:24:53 +0000
Message-ID: <364094.rc1982572280@nixpkgs.nixlore.dev>
In-Reply-To: <364094.rc1879225054@nixpkgs.nixlore.dev>
References: <364094@nixpkgs.nixlore.dev> <364094.rc1879225054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364094#discussion_r1982572280
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ant/package.nix b/pkgs/by-name/an/ant/package.nix
> @@ -11,6 +11,8 @@ stdenv.mkDerivation (finalAttrs: {
>    pname = "ant";
>    version = "1.10.15";
>  
> +  buildInputs = [ jre ];

Overriding can be done by doing which is the same for gradle & kotlin:
```nix
ant.override {
   jdk = jdk8; # for java 8 for example
};
```

But I would say this is better off changing to `jdk` as this is used in development and not production.
The difference between jdk and jre is jre is a runtime thing that is only ment to be used for running an application that is already built and jdk is a development kit with a bit extra for developing a java app for production.
