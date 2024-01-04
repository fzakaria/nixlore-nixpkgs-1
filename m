From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keep-sorted: init at 0.2.0
Date: Thu, 04 Jan 2024 12:49:55 +0000
Message-ID: <278549.rc1441711283@nixpkgs.nixlore.dev>
In-Reply-To: <278549.rc1441587158@nixpkgs.nixlore.dev>
References: <278549@nixpkgs.nixlore.dev> <278549.rc1441587158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278549#discussion_r1441711283
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keep-sorted/package.nix b/pkgs/by-name/ke/keep-sorted/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "keep-sorted";
> +    rev = "v${version}";
> +    hash = "sha256-bCV0XcwgyFTORl/RF1BS7vsM8DmU0Wox3OIEuZBrwSs=";
> +  };
> +
> +  vendorHash = "sha256-yaeqfMAJbQdrqZ0uco6Y5T8vnfjlBJY4IQuGzZg3Ubw=";
> +
> +  CGO_ENABLED = "0";

Why? Couldn't find this in any other package:

```
❯ rg -l 'CGO_ENABLED' | wc -l
96
❯ rg -l 'env.CGO_ENABLED' | wc -l
0
```

Also seems to work fine the way it is:

```
❯ ldd result/bin/keep-sorted 
        not a dynamic executable
```
