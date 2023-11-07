From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: add prompt.enable
Date: Tue, 07 Nov 2023 12:52:03 +0000
Message-ID: <265532.rc1384864399@nixpkgs.nixlore.dev>
In-Reply-To: <265532.patch.2db2f446c27b@nixpkgs.nixlore.dev>
References: <265532@nixpkgs.nixlore.dev> <265532.patch.2db2f446c27b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265532#discussion_r1384864399
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/git.nix b/nixos/modules/programs/git.nix
> @@ -58,6 +58,10 @@ in
>          '';
>        };
>  
> +      prompt = {
> +        enable = mkEnableOption "automatically sourcing git-prompt.sh";

Perhaps extend this description a bit?

`automatically sourcing git-prompt.sh. This does not change $PS1 by itself, but makes the functions for putting git info into $PS1 available`

That said, I'm not sure this module is worth it? You have to configure $PS1 somewhere, and why not source git-prompt.sh there?
