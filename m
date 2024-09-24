From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alive2: init at 0-unstable-2024-09-23
Date: Tue, 24 Sep 2024 10:46:11 +0000
Message-ID: <341643.rc1773102014@nixpkgs.nixlore.dev>
In-Reply-To: <341643.patch.f0961222c906@nixpkgs.nixlore.dev>
References: <341643@nixpkgs.nixlore.dev> <341643.patch.f0961222c906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341643#discussion_r1773102014
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alive2/package.nix b/pkgs/by-name/al/alive2/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    hiredis
> +    llvm_18
> +    ninja
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail 'find_package(Git REQUIRED)' "" \

```suggestion
      --replace-fail 'find_package(Git REQUIRED)' ""
```

And does this really work? Should we replace other commands?
