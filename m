From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ffmpeg: fix segfault using libx265
Date: Sat, 22 Feb 2025 15:34:20 +0000
Message-ID: <383233.rc1966537814@nixpkgs.nixlore.dev>
In-Reply-To: <383233.patch.5602e0eefd8e@nixpkgs.nixlore.dev>
References: <383233@nixpkgs.nixlore.dev> <383233.patch.5602e0eefd8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383233#discussion_r1966537814
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -4,10 +4,10 @@
> [...]
>  , version # ffmpeg ABI version. Also declare this if you're overriding the source.
>  , hash ? "" # hash of the upstream source for the given ABI version
> +, rev ? "" # git revision of the upsteam source
>  , source ? fetchgit {
>      url = "https://git.ffmpeg.org/ffmpeg.git";
> -    rev = "n${version}";
> -    inherit hash;
> +    inherit rev hash;

This must be kept as it's part of the external interface.

I'd just do `rev ? null` and then

```suggestion
    rev = if rev != null then rev else "n${version}";
    inherit hash;
```
