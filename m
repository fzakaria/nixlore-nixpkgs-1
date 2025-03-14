From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soundalike: init at 0.1.2
Date: Fri, 14 Mar 2025 21:27:15 +0000
Message-ID: <388332.rc1996309195@nixpkgs.nixlore.dev>
In-Reply-To: <388332.patch.bd9ebda4bf20@nixpkgs.nixlore.dev>
References: <388332@nixpkgs.nixlore.dev> <388332.patch.bd9ebda4bf20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388332#discussion_r1996309195
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soundalike/package.nix b/pkgs/by-name/so/soundalike/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    owner = "derat";
> +    repo = "soundalike";
> +    tag = "v${version}";
> +    hash = "sha256-mpYUVTj3Zll6kNuK5Mdzv1R7k5FZy6XFghhzmAPPVM8=";
> +  };
> +
> +  vendorHash = "sha256-7hRezOBcjB2wsx/SwV519wg3Azh+0kHMcAoc9aYPM3A=";
> +

```suggestion

  ldflags = [
    "-s"
    "-w"
    "-X"
    "main.buildVersion=${version}"
  ];
```
To mirror the upstream release script. Without the last part it prints this for `-version`:

```
soundalike version [non-release] compiled with go1.24.1 for linux/amd64
fpcalc version 1.5.1 (FFmpeg Lavc61.19.100 Lavf61.7.100 SwR5.3.100)
```
