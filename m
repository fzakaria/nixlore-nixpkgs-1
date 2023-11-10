From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apx: 1.8.2 -> 2.0.0
Date: Fri, 10 Nov 2023 08:31:11 +0000
Message-ID: <266262.rc1389072155@nixpkgs.nixlore.dev>
In-Reply-To: <266262.rc1388117456@nixpkgs.nixlore.dev>
References: <266262@nixpkgs.nixlore.dev> <266262.rc1388117456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266262#discussion_r1389072155
X-GitHub-Login: chewblacka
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

Many thanks for the useful suggestions! I have incorporated them. But I have an question I would like your input on. Should I bring in `podman` as a dependency at all, or leave the choice & set-up of containerization up to the user?

`podman` as a dep means `apx` works out of the box. But if the user wants to use docker this overrides that.

Leaving out `podman` as a dep means the user chooses their own containerization set-up. But if they haven't installed `podman` / `docker` it means the app will tell them a core-component is missing. As a point of comparison `distrobox` itself doesn't have either `podman` or `docker` as a dep, though obviously it needs one or both to be installed in order to run. I'm inclined to leave it out following `distrobox`. Any thoughts?
