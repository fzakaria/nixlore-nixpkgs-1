From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/iso-image: Consolidate ISOs Using Specialisations.
Date: Sat, 22 Feb 2025 23:45:45 +0000
Message-ID: <355893.rc1966626953@nixpkgs.nixlore.dev>
In-Reply-To: <355893.patch.674a41e91344@nixpkgs.nixlore.dev>
References: <355893@nixpkgs.nixlore.dev> <355893.patch.674a41e91344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355893#discussion_r1966626953
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -68,11 +75,19 @@ sub runCommand {
>      elsif ($arg eq "--flake") {
>          $flake = 1;
>      }
> +    elsif ($arg eq "--kernel") {
> +        $n++;
> +        $kernel = $ARGV[$n];
> +        die "$0: ‘--kernel’ requires an argument\n" unless defined $kernel;

Maybe you should also handle the case where $kernel starts with -- ?
```suggestion
        die "$0: ‘--kernel’ requires an argument\n" unless defined $kernel && $kernel !~ /^--/;
```
