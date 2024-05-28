From: "hjkatz" <hjkatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve the retry attempts, error conditions, and IPv6 attempts for fetching ec2 metadata from IMDS
Date: Tue, 28 May 2024 15:26:21 +0000
Message-ID: <314427.rc1617509372@nixpkgs.nixlore.dev>
In-Reply-To: <314427.rc1617414130@nixpkgs.nixlore.dev>
References: <314427@nixpkgs.nixlore.dev> <314427.rc1617414130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314427#discussion_r1617509372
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

The script could try ipv4/6 back and forth until it finds a working token rather than trying all at once. i.e. we move the retry logic out of curl's opts and into the bash function.
