From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alive2: init at 0-unstable-2024-09-23
Date: Tue, 24 Sep 2024 08:23:42 +0000
Message-ID: <341643.rc1772890109@nixpkgs.nixlore.dev>
In-Reply-To: <341643.patch.f0961222c906@nixpkgs.nixlore.dev>
References: <341643@nixpkgs.nixlore.dev> <341643.patch.f0961222c906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341643#discussion_r1772890109
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alive2/package.nix b/pkgs/by-name/al/alive2/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    ninja
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace 'git describe --tags --dirty --always' 'echo "05a964284056b38a6dc1f807e7acad64a0308328"' \
> +      --replace 'GIT_' "" \
> +      --replace 'git ' ""

```suggestion
      --replace-fail 'git describe --tags --dirty --always' 'echo "05a964284056b38a6dc1f807e7acad64a0308328"' \
      --replace-fail 'GIT_' "" \
      --replace-fail 'git ' ""
```

`--replace` is deprecated.
