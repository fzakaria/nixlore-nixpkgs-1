From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neomutt: 20240425 -> 20241002
Date: Sat, 05 Oct 2024 16:20:18 +0000
Message-ID: <345991.rc1788640989@nixpkgs.nixlore.dev>
In-Reply-To: <345991.rc1788640013@nixpkgs.nixlore.dev>
References: <345991@nixpkgs.nixlore.dev> <345991.rc1788640013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345991#discussion_r1788640989
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/neomutt/default.nix b/pkgs/applications/networking/mailreaders/neomutt/default.nix
> @@ -35,15 +35,19 @@
>    withContrib ? true,
>  }:
>  
> +assert lib.warnIf (
> +  enableMixmaster
> +) "Support for mixmaster has been removed from neomutt since the 20241002 release" true;
> +

I think it would be helpful to display a message to folks that use the `enableMixaster`, so they become aware of the change. After a few more releases the option could and probaly should be removed.
