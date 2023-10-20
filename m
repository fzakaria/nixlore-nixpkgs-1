From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] nixos/users-groups: add new xdg-compliant paths to `environment.profiles`
Date: Fri, 20 Oct 2023 17:52:22 +0000
Message-ID: <262129.rc1367334368@nixpkgs.nixlore.dev>
In-Reply-To: <262129.rc1367129970@nixpkgs.nixlore.dev>
References: <262129@nixpkgs.nixlore.dev> <262129.rc1367129970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262129#discussion_r1367334368
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -686,6 +686,8 @@ in {
>  
>      environment.profiles = [
>        "$HOME/.nix-profile"
> +      "\${XDG_STATE_HOME}/nix/profile"

https://github.com/NixOS/nixpkgs/pull/260764

> Expandable variables must be wrapped in {} <$XDG_STATE_HOME/nix/profile/lib

${X} is to not have pam warnings and still work in bash

$HOME is special-cased https://github.com/NixOS/nixpkgs/blob/f99e5f03cc0aa231ab5950a15ed02afec45ed51a/nixos/modules/config/system-environment.nix#L75
