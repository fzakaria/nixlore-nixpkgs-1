From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/iso-image: Consolidate ISOs Using Specialisations.
Date: Sun, 23 Feb 2025 01:09:40 +0000
Message-ID: <355893.rc1966641970@nixpkgs.nixlore.dev>
In-Reply-To: <355893.rc1966626953@nixpkgs.nixlore.dev>
References: <355893@nixpkgs.nixlore.dev> <355893.rc1966626953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355893#discussion_r1966641970
X-GitHub-Login: ElvishJerricco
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

@marcusramberg That's (effectively) already handled below, where the value of the `--kernel` argument is checked for validity. I would think the error `invalid kernel: '--root'` would be clear enough
