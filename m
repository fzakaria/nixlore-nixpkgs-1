From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wakatime-cli: 1.102.3 -> 1.112.1
Date: Mon, 03 Feb 2025 14:00:11 +0000
Message-ID: <378664.rc1939424447@nixpkgs.nixlore.dev>
In-Reply-To: <378664.patch.4c6260bd9167@nixpkgs.nixlore.dev>
References: <378664@nixpkgs.nixlore.dev> <378664.patch.4c6260bd9167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378664#discussion_r1939424447
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wakatime-cli/package.nix b/pkgs/by-name/wa/wakatime-cli/package.nix
> @@ -8,23 +8,27 @@
> [...]
>      "-s"
>      "-w"
>      "-X github.com/wakatime/wakatime-cli/pkg/version.Version=${version}"
>    ];
>  
> +  preCheck = ''
> +    export HOME=$(mktemp -d)
> +  '';

We have a [hook](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/stdenv.chapter.md#writable-tmpdir-as-homesh-writable-tmpdir-as-homesh) doing this now.
```suggestion
  nativeCheckInputs = [
    writableTmpDirAsHomeHook
  ];
```
