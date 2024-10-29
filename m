From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hostmux: 1.4.0 -> 1.4.1, add passthru.updateScript
Date: Tue, 29 Oct 2024 14:47:21 +0000
Message-ID: <351639.rc1820953104@nixpkgs.nixlore.dev>
In-Reply-To: <351639.patch.6dd2be2e3075@nixpkgs.nixlore.dev>
References: <351639@nixpkgs.nixlore.dev> <351639.patch.6dd2be2e3075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351639#discussion_r1820953104
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hostmux/default.nix b/pkgs/tools/misc/hostmux/default.nix
> @@ -29,8 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
>    postPatch = ''
>      substituteInPlace hostmux \
>        --replace "SSH_CMD=ssh" "SSH_CMD=${openssh}/bin/ssh" \
> -      --replace "tmux -2" "${tmux}/bin/tmux -2" \
> -      --replace "tmux s" "${tmux}/bin/tmux s"
> +      --replace "TMUX_CMD=tmux" "TMUX_CMD=${tmux}/bin/tmux"

```suggestion
      --replace "TMUX_CMD=tmux" "TMUX_CMD=${lib.getExe tmux}"
```
