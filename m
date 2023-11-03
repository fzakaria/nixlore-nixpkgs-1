From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deltachat-desktop: 1.40.4 -> unstable-2023-11-02 (security)
Date: Fri, 03 Nov 2023 18:22:48 +0000
Message-ID: <265024.rc1382081589@nixpkgs.nixlore.dev>
In-Reply-To: <265024.rc1381921781@nixpkgs.nixlore.dev>
References: <265024@nixpkgs.nixlore.dev> <265024.rc1381921781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265024#discussion_r1382081589
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deltachat/default.nix b/pkgs/development/python-modules/deltachat/default.nix
> @@ -56,8 +56,11 @@ buildPythonPackage rec {
> [...]
> +  meta = {
>      description = "Python bindings for the Delta Chat Core library";
>      homepage = "https://github.com/deltachat/deltachat-core-rust/tree/master/python";
> -  };
> +    license = lib.licenses.mpl20;
> +    maintainers = with lib.maintainers; [ dotlambda srapenne ];
> +    platforms = lib.platforms.unix;
> +};

It was fixing the evaluation error. Please don't call my changes useless. I spent time convincing upstream to finally upgrade electron so we can have a safe electron again.
