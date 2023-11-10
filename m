From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apx: 1.8.2 -> 2.0.0
Date: Fri, 10 Nov 2023 13:25:57 +0000
Message-ID: <266262.rc1389391151@nixpkgs.nixlore.dev>
In-Reply-To: <266262.rc1388117456@nixpkgs.nixlore.dev>
References: <266262@nixpkgs.nixlore.dev> <266262.rc1388117456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266262#discussion_r1389391151
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/apx/default.nix b/pkgs/tools/package-management/apx/default.nix
> @@ -30,25 +30,24 @@ buildGoModule rec {
>    postInstall = ''
>      mkdir -p $out/etc/apx
> 
> -    cat > "$out/etc/apx/config.json" <<EOF
> +    # https://github.com/Vanilla-OS/apx/blob/main/config/apx.json
> +    cat > "$out/etc/apx/apx.json" <<EOF

Since both docker (requiring a daemon), and podman (requiring some configuration files?) need some system-wide setup to work correctly, I think leaving them out is fine. If an out of the box experience is needed, we can provide a nixos module instead.
