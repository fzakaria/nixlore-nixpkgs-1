From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chromium: make package option nullable
Date: Sat, 10 Aug 2024 22:04:33 +0000
Message-ID: <333685.rc1712763371@nixpkgs.nixlore.dev>
In-Reply-To: <333685.rc1712744605@nixpkgs.nixlore.dev>
References: <333685@nixpkgs.nixlore.dev> <333685.rc1712744605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333685#discussion_r1712763371
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
> @@ -122,7 +122,7 @@ in
>    ###### implementation
>  
>    config = lib.mkIf cfg.enable {
> -    environment.systemPackages = [ cfg.package ];
> +    environment.systemPackages = lib.optional (cfg.package != null) cfg.package;

This is an opinionated suggestion, this is the reason why it is just a comment.

I suggested to use `optionals` (_plural form, it's important_) here for two reasons:
1) Not the most important... but `environment.systemPackages` is plural form and semantically it makes more sense. Also, it requires a list, and it's perhaps better to use `lib.optionals` because of reason 2 hereunder.
2) The brackets needs to be added explicitly, lowering the barrier and cognitive load of the Nix language. To illustrate this, someone new to the nix language might believe that the attribute takes a since argument because brackets are added implicitly.
