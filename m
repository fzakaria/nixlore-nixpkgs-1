From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmospwd: Fix static compilation
Date: Sat, 18 Nov 2023 14:32:42 +0000
Message-ID: <268220.rc1398218873@nixpkgs.nixlore.dev>
In-Reply-To: <268220.patch.1ed3858f7ceb@nixpkgs.nixlore.dev>
References: <268220@nixpkgs.nixlore.dev> <268220.patch.1ed3858f7ceb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268220#discussion_r1398218873
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cmospwd/default.nix b/pkgs/tools/security/cmospwd/default.nix
> @@ -12,6 +12,8 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-8pbSl5eUsKa3JrgK/JLk0FnGXcJhKksJN3wWiDPYYvQ=";
>    };
>  
> +  patches = [ ./fix-compiler.patch ];

```suggestion
  makeFlags = [ "CC:=$(CC)" ];
```

There is no need for a patch.
