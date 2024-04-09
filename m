From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Add network library
Date: Tue, 09 Apr 2024 16:32:34 +0000
Message-ID: <299409.rc1557967450@nixpkgs.nixlore.dev>
In-Reply-To: <299409.patch.ff6f0e22d6d9@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev> <299409.patch.ff6f0e22d6d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409#discussion_r1557967450
X-GitHub-Login: infinisil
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

Ideally you shouldn't have to test internal functions, such that the internals can be refactored without breaking any tests. I'd really recommend only having tests for public functions.

Note that in the `lib.fileset` library tests I'm limiting references to internal functions to special cases where it's hard or impossible to test the public interface.
