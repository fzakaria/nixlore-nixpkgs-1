From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-editor: init at 25.3.0
Date: Tue, 30 Jul 2024 14:42:48 +0000
Message-ID: <317557.rc1697095504@nixpkgs.nixlore.dev>
In-Reply-To: <317557.patch.4f2b5f378856@nixpkgs.nixlore.dev>
References: <317557@nixpkgs.nixlore.dev> <317557.patch.4f2b5f378856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317557#discussion_r1697095504
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-editor/package.nix b/pkgs/by-name/au/auto-editor/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +        --replace-fail '"pyav==12.0.5"' '"av"' \
> +        --replace-fail '"ae-ffmpeg==1.2.*",' ""
> +
> +    # thanks to the patches above, this is no longer needed
> +    rm -r ae-ffmpeg
> +  '';
> +
> +  build-system = [ setuptools ];

```suggestion
  build-system = with python3Packages; [ setuptools ];
```
