From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reSnap: init at 2.5.2
Date: Mon, 19 Aug 2024 19:20:19 +0000
Message-ID: <334700.rc1722244919@nixpkgs.nixlore.dev>
In-Reply-To: <334700.patch.e2039ee404e8@nixpkgs.nixlore.dev>
References: <334700@nixpkgs.nixlore.dev> <334700.patch.e2039ee404e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334700#discussion_r1722244919
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/resnap/package.nix b/pkgs/by-name/re/resnap/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  name = "reSnap";
> +
> +  runtimeInputs = with pkgs; [
> +    ffmpeg
> +    feh
> +    imagemagick_light
> +    lz4
> +  ];

Don't use `pkgs` inside the derivation. Instead, add the dependencies to the inputs.

```suggestion
  runtimeInputs = [
    ffmpeg
    feh
    imagemagick_light
    lz4
  ];
```
