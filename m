From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmountains: 2.10 -> 2.11
Date: Thu, 20 Mar 2025 17:32:47 +0000
Message-ID: <388563.rc2006139629@nixpkgs.nixlore.dev>
In-Reply-To: <388563.patch.5c71fd644710@nixpkgs.nixlore.dev>
References: <388563@nixpkgs.nixlore.dev> <388563.patch.5c71fd644710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388563#discussion_r2006139629
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmountains/package.nix b/pkgs/by-name/xm/xmountains/package.nix
> @@ -2,36 +2,40 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "spbooth";
>      repo = "xmountains";
> -    rev = "aa3bcbfed228adf3fff0fe4295589f13fc194f0b";
> -    sha256 = "0dx4n2y736lv04sj41cp1dw8n5zkw5gyd946a6zsiv0k796s9ra9";
> +    rev = "5ed87c3b68c91dbae93290182e2c9d247223cae3";
> +    hash = "sha256-q2+aJ5ISoSXUW4BaAf9Qq/d+DEBSylceZNKKmN4SbQQ=";
>    };

v2.11 already has the fix, which your `hash` already points at (Note that this comment has the same sha256 hash as your package)
```nix
stdenv.mkDerivation(finalAttrs: {
  pname = "xmountains";
  version = "2.11";

  src = fetchFromGitHub {
    owner = "spbooth";
    repo = "xmountains";
    tag = "v${finalAttrs.version}";
    hash = "sha256-q2+aJ5ISoSXUW4BaAf9Qq/d+DEBSylceZNKKmN4SbQQ=0";
  };
```
