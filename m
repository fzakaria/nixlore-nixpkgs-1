From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clicker: init at v0.3.1
Date: Thu, 22 Aug 2024 11:14:13 +0000
Message-ID: <330684.rc1726858831@nixpkgs.nixlore.dev>
In-Reply-To: <330684.patch.ff0d3ad15379@nixpkgs.nixlore.dev>
References: <330684@nixpkgs.nixlore.dev> <330684.patch.ff0d3ad15379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330684#discussion_r1726858831
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-clicker/package.nix b/pkgs/by-name/wl/wl-clicker/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  meta = with lib; {
> +    description = "Wayland autoclicker";
> +    longDescription = "Script for auto clicking at incredibly high speeds - user must be a part of `input` group to run.";
> +    homepage = "https://github.com/phonetic112/wl-clicker";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.Flameopathic ];
> +    mainProgram = "wl-clicker";
> +    platforms = platforms.all;

It currently fails on aarch64-linux. We should either fix fix the build or mark as broken. Also, I assume 

```suggestion
    platforms = platforms.unix;
```

is more appropriate here.
