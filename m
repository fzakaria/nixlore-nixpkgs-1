From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: provide a global timeout
Date: Mon, 23 Oct 2023 10:07:48 +0000
Message-ID: <262839.rc1368429904@nixpkgs.nixlore.dev>
In-Reply-To: <262839.patch.d4d7550108e4@nixpkgs.nixlore.dev>
References: <262839@nixpkgs.nixlore.dev> <262839.patch.d4d7550108e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262839#discussion_r1368429904
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
> @@ -123,6 +124,18 @@ in
> [...]
>      };
>  
> +    globalTimeout = mkOption {
> +      description = mdDoc ''
> +        A global timeout for the complete test, expressed in seconds.
> +        Beyond that timeout, every resource will be killed and released and the test will fail.
> +
> +        By default, we use a 24 hours timeout.

24 sounds very long. What about 6 hours? Do we have any tests that run longer? If they do it's probably better if they manually override the timeout anyway.

Edit: See also @tfc comment. I agree with it. The stricter the better.
