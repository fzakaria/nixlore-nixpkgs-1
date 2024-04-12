From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Fri, 12 Apr 2024 04:25:28 +0000
Message-ID: <299409.rc1561997176@nixpkgs.nixlore.dev>
In-Reply-To: <299409.rc1557967450@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev> <299409.rc1557967450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#discussion_r1561997176
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/tests.sh b/lib/network/tests.sh
> @@ -0,0 +1,136 @@
> [...]
> +
> +# Test pow function
> +expectEqual 'internal.common.pow 2 0' '1'
> +expectEqual 'internal.common.pow 2 3' '8'
> +expectFailure 'internal.common.pow 2 (-1)' 'lib.network.pow: Exponent cannot be negative.'
> +
> +# Test basic cases for encoding IPv4 address.
> +expectEqual 'internal.ipv4._encode 0' '"0.0.0.0"'

Good call. Cleaned up the and it looks much better.
Left the test for the pow function.
