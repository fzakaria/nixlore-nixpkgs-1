From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anytype: 0.42.3 -> 0.42.4
Date: Sat, 17 Aug 2024 14:13:14 +0000
Message-ID: <333883.rc1720782590@nixpkgs.nixlore.dev>
In-Reply-To: <333883.patch.43ac742526c6@nixpkgs.nixlore.dev>
References: <333883@nixpkgs.nixlore.dev> <333883.patch.43ac742526c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333883#discussion_r1720782590
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
> @@ -11,12 +11,11 @@ let
>    };
>    appimageContents = appimageTools.extractType2 { inherit name src; };
>  in appimageTools.wrapType2 {
> -  inherit name src;
> +  inherit pname name src;

```suggestion
  inherit pname version src;
```

please also do this inside `appimageTools.extractType2`
