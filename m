From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ant: use upstream launcher script
Date: Sat, 06 Dec 2025 15:35:20 +0000
Message-ID: <364094.rc2595040952@nixpkgs.nixlore.dev>
In-Reply-To: <364094.rc1879225054@nixpkgs.nixlore.dev>
References: <364094@nixpkgs.nixlore.dev> <364094.rc1879225054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364094#discussion_r2595040952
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

> From the [Ant homepage](https://ant.apache.org/):
> 
> > Ant can also be used effectively to build non Java applications, for instance C or C++ applications.
> 
> Because of this, I don't think we should include JDK by default.

I agree to this, since this tool isn't just building java I think it should be up to the user via overriding so add a couple overides like `javaSupport ? true` enabled by default, but add others as well.
