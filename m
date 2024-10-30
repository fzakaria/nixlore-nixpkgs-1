From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hiddify-app: init at 2.5.7-unstable-2024-10-30
Date: Wed, 30 Oct 2024 11:45:49 +0000
Message-ID: <352012.rc1822449787@nixpkgs.nixlore.dev>
In-Reply-To: <352012.patch.03cb16eb2ea1@nixpkgs.nixlore.dev>
References: <352012@nixpkgs.nixlore.dev> <352012.patch.03cb16eb2ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352012#discussion_r1822449787
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hi/hiddify-app/package.nix b/pkgs/by-name/hi/hiddify-app/package.nix
> @@ -0,0 +1,184 @@
> [...]
> +      };
> +  };
> +
> +  patchPhase = ''
> +    runHook prePatch
> +    substituteInPlace ./linux/my_application.cc --replace-fail "./hiddify.png" "${placeholder "out"}/share/pixmaps/hiddify.png"
> +    runHook postPatch
> +  '';

```suggestion
  postPatch = ''
    substituteInPlace ./linux/my_application.cc \
      --replace-fail "./hiddify.png" "${placeholder "out"}/share/pixmaps/hiddify.png"
  '';
```
