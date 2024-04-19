From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knot-resolver: add luaPackages.psl
Date: Fri, 19 Apr 2024 09:17:30 +0000
Message-ID: <305154.rc1572083272@nixpkgs.nixlore.dev>
In-Reply-To: <305154.rc1572068464@nixpkgs.nixlore.dev>
References: <305154@nixpkgs.nixlore.dev> <305154.rc1572068464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305154#discussion_r1572083272
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/knot-resolver/default.nix b/pkgs/servers/dns/knot-resolver/default.nix
> @@ -114,7 +114,8 @@ wrapped-full = runCommand unwrapped.name
>        # For http module, prefill module, trust anchor bootstrap.
>        # It brings lots of deps; some are useful elsewhere (e.g. cqueues).
>        http
> -      # psl isn't in nixpkgs yet, but policy.slice_randomize_psl() seems not important.
> +      # used by policy.slice_randomize_psl()

Sounds safe enough to me, but longterm future/maintenance of PSL stuff seems unclear.
