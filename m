From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] fetch{rpm,deb}: init
Date: Wed, 27 Nov 2024 22:50:41 +0000
Message-ID: <359152.rc1861320656@nixpkgs.nixlore.dev>
In-Reply-To: <359152.patch.bdeea0ad9e8a@nixpkgs.nixlore.dev>
References: <359152@nixpkgs.nixlore.dev> <359152.patch.bdeea0ad9e8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359152#discussion_r1861320656
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchdeb/default.nix b/pkgs/build-support/fetchdeb/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    else basename
> +  );
> +in
> +fetchurl (
> +  args
> +  // {
> +    inherit name;
> +    nativeBuildInputs = [ dpkg ];

```suggestion
    nativeBuildInputs = (args.nativeBuildInputs or [] ++ [ dpkg ];
```
