From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: fix Darwin and musl tests
Date: Thu, 22 May 2025 19:03:48 +0000
Message-ID: <409705.rc2103227898@nixpkgs.nixlore.dev>
In-Reply-To: <409705.patch.6b961cfe3017@nixpkgs.nixlore.dev>
References: <409705@nixpkgs.nixlore.dev> <409705.patch.6b961cfe3017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409705#discussion_r2103227898
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -34,8 +34,11 @@ in
> [...]
>      extraMeta = {
> -      maintainers = [ lib.maintainers.philiptaron ];
> -      teams = [ lib.teams.helsinki-systems ];
> +      maintainers = with lib.maintainers; [
> +        philiptaron
> +        numinit
> +      ];
> +      teams = with lib.teams; [ helsinki-systems ];

I don't like the `with` but it's definitely not blocking.
