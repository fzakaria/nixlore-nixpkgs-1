From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qdiskinfo: init at 0.2
Date: Sat, 17 Aug 2024 23:46:52 +0000
Message-ID: <334388.rc1720854378@nixpkgs.nixlore.dev>
In-Reply-To: <334388.patch.745c7c016504@nixpkgs.nixlore.dev>
References: <334388@nixpkgs.nixlore.dev> <334388.patch.745c7c016504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334388#discussion_r1720854378
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qd/qdiskinfo/package.nix b/pkgs/by-name/qd/qdiskinfo/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE:STRING=MinSizeRel"
> +    "-DQT_VERSION_MAJOR=6"
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/QDiskInfo \
> +      --prefix PATH : ${smartmontools}/bin

Does it expect to see the same version of smartmontools that it saw at build time? If not, this should be suffixed in order to not violate the principle of least surprise.

```suggestion
      --suffix PATH : ${smartmontools}/bin
```
