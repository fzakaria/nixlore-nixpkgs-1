From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] voicevox: init at 0.20.0
Date: Mon, 30 Sep 2024 02:36:36 +0000
Message-ID: <319403.rc1780331854@nixpkgs.nixlore.dev>
In-Reply-To: <319403.patch.281176b9bf0b@nixpkgs.nixlore.dev>
References: <319403@nixpkgs.nixlore.dev> <319403.patch.281176b9bf0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319403#discussion_r1780331854
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/voicevox-engine/package.nix b/pkgs/by-name/vo/voicevox-engine/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +    pyworld
> +    passthru.pyopenjtalk
> +    semver
> +    platformdirs
> +    soxr
> +    pydantic
> +    starlette
> +  ];

Because of nasty `with`, when using with to factor a list, ensure that each element is part of the factored element.

```suggestion
  dependencies =  [ passthru.pyopenjtalk ] ++ (with python3Packages; [
    numpy
    fastapi
    jinja2
    python-multipart
    uvicorn
    soundfile
    pyyaml
    pyworld
    semver
    platformdirs
    soxr
    pydantic
    starlette
  ]);
```
