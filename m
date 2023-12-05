From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scripts/create-amis.sh: Update region list
Date: Tue, 05 Dec 2023 17:35:02 +0000
Message-ID: <272307.rc1416049224@nixpkgs.nixlore.dev>
In-Reply-To: <272307.patch.4d1f62836e26@nixpkgs.nixlore.dev>
References: <272307@nixpkgs.nixlore.dev> <272307.patch.4d1f62836e26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272307#discussion_r1416049224
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/create-amis.sh b/nixos/maintainers/scripts/ec2/create-amis.sh
> @@ -27,31 +27,37 @@ var ${bucket:=nixos-amis}
>  var ${service_role_name:=vmimport}
>  
>  # Output of the command:
> -# > aws ec2 describe-regions --all-regions --query "Regions[].{Name:RegionName}" --output text | sort
> +# $ nix-shell -I nixpkgs=. -p awscli --run 'aws ec2 describe-regions --region us-east-1 --all-regions --query "Regions[].{Name:RegionName}" --output text | sort | sed -e s/^/\ \ /'

`--region` is somewhat odd, but required.
