From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-japanese: init at 0-unstable-2023-08-02
Date: Sun, 06 Oct 2024 01:51:51 +0000
Message-ID: <295849.rc1788807816@nixpkgs.nixlore.dev>
In-Reply-To: <295849.patch.40a4559adbfe@nixpkgs.nixlore.dev>
References: <295849@nixpkgs.nixlore.dev> <295849.patch.40a4559adbfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295849#discussion_r1788807816
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-japanese/package.nix b/pkgs/by-name/ri/rime-japanese/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    hash = "sha256-/mIIyCu8V95ArKo/vIS3qAiD8InUmk8fAF/wejxRxGw=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/rime-data/
> +    cp japanese.*.yaml $out/share/rime-data/

Just a suggestion, since I'm already posting. Not a blocker :)

```suggestion
    install -D japanese.*.yaml -t "$out/share/rime-data"
```
