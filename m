From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasticity: init at 1.4.15
Date: Mon, 11 Mar 2024 04:22:00 +0000
Message-ID: <291443.rc1519142399@nixpkgs.nixlore.dev>
In-Reply-To: <291443.patch.58199db3877e@nixpkgs.nixlore.dev>
References: <291443@nixpkgs.nixlore.dev> <291443.patch.58199db3877e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291443#discussion_r1519142399
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasticity/package.nix b/pkgs/by-name/pl/plasticity/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +
> +  runHook postInstall
> +'';
> +
> +  #--use-gl=desktop for it to use hardware rendering it seems. Otherwise there are terrible framerates
> +  postInstall = ''
> +    substituteInPlace share/applications/Plasticity.desktop \
> +      --replace 'Exec=Plasticity %U' "Exec=Plasticity --use-gl=egl %U"

```suggestion
      --replace-fail 'Exec=Plasticity %U' "Exec=Plasticity --use-gl=egl %U"
```

replace has been deprecated 
https://nixos.org/manual/nixpkgs/unstable/#fun-substitute
