From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rt: 5.0.3 -> 5.0.5
Date: Sat, 21 Oct 2023 00:58:54 +0000
Message-ID: <262283.rc1367578924@nixpkgs.nixlore.dev>
In-Reply-To: <262283.rc1367137829@nixpkgs.nixlore.dev>
References: <262283@nixpkgs.nixlore.dev> <262283.rc1367137829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262283#discussion_r1367578924
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -6257,12 +6257,12 @@ with self; {
> [...]
> -      url = "mirror://cpan/authors/id/A/AL/ALEXMV/Date-Extract-0.06.tar.gz";
> -      hash = "sha256-vHZY1cUMNSXsDvy1Ujal3i1dT8BvwUf6OSnI8JU82is=";
> +      url = "mirror://cpan/authors/id/E/ET/ETHER/Date-Extract-0.07.tar.gz";
> +      hash = "sha256-+geIBK3k7uwd4UcuDguwR65i5MjU1QIHAbnlBXfFuPQ=";
>      };
> -    buildInputs = [ TestMockTime ];
> +    buildInputs = [ TestMockTime TestMockTimeHiRes ];
>      propagatedBuildInputs = [ DateTimeFormatNatural ];

Sorry my bad, this also depends on 30975d969998a6ec618a4d15768a2ac3412592fe which adds `propagatedBuildInputs = [ TestMockTime ];` to `TestMockTimeHiRes`.

You can add back `TestMockTime` as a buildInput here and I'll sort it out when it reaches staging-next, or cherry pick in that commit.
