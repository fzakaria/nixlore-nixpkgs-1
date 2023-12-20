From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpich: optional pmix support
Date: Wed, 20 Dec 2023 11:31:27 +0000
Message-ID: <274804.rc1432601476@nixpkgs.nixlore.dev>
In-Reply-To: <274804.patch.95ae31a015c0@nixpkgs.nixlore.dev>
References: <274804@nixpkgs.nixlore.dev> <274804.patch.95ae31a015c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274804#discussion_r1432601476
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
> @@ -45,6 +57,9 @@ stdenv.mkDerivation  rec {
>    '';
>  
>    meta = with lib; {
> +    # --with-pmix silently disables gforker
> +    broken = ((builtins.elem "gforker" processManagers) && pmixSupport);
> +

```suggestion
```
The hydra forker is also disabled, once you turn on PMIx. It seems that pmix mutually exclusive with all other PMs? I would rather add a comment to the pmixSupport option, mention that.
