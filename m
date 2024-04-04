From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upsun: init at 5.0.12
Date: Thu, 04 Apr 2024 12:44:57 +0000
Message-ID: <299451.rc1551610669@nixpkgs.nixlore.dev>
In-Reply-To: <299451.patch.6805bd7bb0f1@nixpkgs.nixlore.dev>
References: <299451@nixpkgs.nixlore.dev> <299451.patch.6805bd7bb0f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299451#discussion_r1551610669
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upsun/package.nix b/pkgs/by-name/up/upsun/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  dontBuild = true;
> +
> +  sourceRoot = ".";
> +  installPhase = ''
> +    install -Dm755 upsun $out/bin/upsun
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```

Either use `lib.foo`, or `with lib; foo`, don't mix them. Of course, it's better to write `lib.foo`
