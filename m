From: "hjkatz" <hjkatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve the retry attempts, error conditions, and IPv6 attempts for fetching ec2 metadata from IMDS
Date: Tue, 28 May 2024 15:06:32 +0000
Message-ID: <314427.rc1617431369@nixpkgs.nixlore.dev>
In-Reply-To: <314427.rc1617414130@nixpkgs.nixlore.dev>
References: <314427@nixpkgs.nixlore.dev> <314427.rc1617414130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314427#discussion_r1617431369
X-GitHub-Login: hjkatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/ec2-metadata-fetcher.sh b/nixos/modules/virtualisation/ec2-metadata-fetcher.sh
> @@ -2,34 +2,91 @@ metaDir=/etc/ec2-metadata
> [...]
> -    --connect-timeout 1 \
> -    -H "X-aws-ec2-metadata-token-ttl-seconds: 600" \
> -    http://169.254.169.254/latest/api/token
> +  # use a longer retry time to test for both ipv4 and ipv6 connectivity
> +  token=""
> +
> +  # first test ipv4
> +  token=$(

Agreed. While implementing this I think there should be a separate trigger or method for identifying which connectivity is preferred, then use that connectivity explicitly.

I'm curious if there's a way we could query the interfaces attached and see if any ipv6 address is available, if so, then we try that first.

But I still think it's odd that dhcp grants ipv6 before ipv4...

What ideas do you have for this script? I'm happy to help implement
