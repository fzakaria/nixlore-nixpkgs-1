From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: Make `~/.ssh/authorized_keys` optional in AuthorizedKeysFiles
Date: Tue, 09 Jan 2024 22:09:26 +0000
Message-ID: <279894.rc1446673452@nixpkgs.nixlore.dev>
In-Reply-To: <279894.patch.d745d837dccf@nixpkgs.nixlore.dev>
References: <279894@nixpkgs.nixlore.dev> <279894.patch.d745d837dccf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279894#discussion_r1446673452
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -296,6 +296,17 @@ in
>          '';
>        };
>  
> +      authorizedKeysInHomedir = mkOption {
> +        type = types.bool;
> +        default = true;

I would personally go with not defaulting this to true and just adding a changelog entry. I assume that's the behaviour that most people expect and it's the same thing we did for `~/bin` some time ago.
