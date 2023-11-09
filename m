From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apx: 1.8.2 -> 2.0.0
Date: Thu, 09 Nov 2023 14:50:18 +0000
Message-ID: <266262.rc1388117456@nixpkgs.nixlore.dev>
In-Reply-To: <266262.patch.f30fdf2d9018@nixpkgs.nixlore.dev>
References: <266262@nixpkgs.nixlore.dev> <266262.patch.f30fdf2d9018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266262#discussion_r1388117456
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

And I do not think this configuration file is loaded by default: https://github.com/Vanilla-OS/apx/blob/aedd84b64f92fdeb3942d209b26c6f1f2337f335/settings/config.go#L35
