From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: Allow passing `{host,build}Platform` directly + Nixpkgs fn docs
Date: Wed, 18 Nov 2026 13:27:35 +0000
Message-ID: <324614.rc4614657615@nixpkgs.nixlore.dev>
In-Reply-To: <324614.rc4613888721@nixpkgs.nixlore.dev>
References: <324614@nixpkgs.nixlore.dev> <324614.rc4613888721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324614#discussion_r4614657615
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/as-a-function.chapter.md b/doc/using/as-a-function.chapter.md
> @@ -103,12 +103,15 @@ pkgs.hello
>  These parameters existed before [`hostPlatform` and `buildPlatform`](#sec-nixpkgs-arguments-platforms) were introduced.
>  They are still supported, but are not recommended for new code.
>  
> -The main difference is that these parameters default to [`builtins.currentSystem`], which is not recommended for pure code.
> +The main difference is that these parameters default to [`builtins.currentSystem`], which does not work for pure code.

I agree in general with this approach @hsjobeki, but the general information of how to do things right for new code, is written in the `# Cross compiled packages` section above this sentence... A non-delving to details user will encounter the Legacy title in the below `{#sec-nixpkgs-arguments-systems-legacy}` section, and probably skip it. Reading a "legacy" related header implies this is a more advanced topic.
