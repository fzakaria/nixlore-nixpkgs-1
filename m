From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkeysnail: fix build
Date: Thu, 27 Feb 2025 20:41:52 +0000
Message-ID: <385401.rc1974310558@nixpkgs.nixlore.dev>
In-Reply-To: <385401.patch.99142b983957@nixpkgs.nixlore.dev>
References: <385401@nixpkgs.nixlore.dev> <385401.patch.99142b983957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385401#discussion_r1974310558
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xk/xkeysnail/package.nix b/pkgs/by-name/xk/xkeysnail/package.nix
> @@ -1,38 +1,38 @@
> [...]
> -    sha256 = "0plcpb4ndzfsd5hj32m0g32swnhyph9sd759cdhhzmjvlq3j8q6p";
> +    hash = "sha256-12AkB6Zb1g9hY6mcphO8HlquxXigiiFhadr9Zsm6jF4=";
>    };
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/mooz/xkeysnail/pull/181.patch";

The contents of this path can change if the linked PR is updated, breaking this derivation. 

There's a similar issue where a URL like `https://github.com/mooz/xkeysnail/pull/181/commits/457ab424fb32c4bfc6e6ea307752a2ce5d77853b.patch` can start to 404 if the PR is force-pushed.

Therefore, you should link to the PR in a comment and use a link directly to the relevant commit:

```suggestion
      # https://github.com/mooz/xkeysnail/pull/181
      url = "https://github.com/shicks/xkeysnail/commit/457ab424fb32c4bfc6e6ea307752a2ce5d77853b.patch";
```
