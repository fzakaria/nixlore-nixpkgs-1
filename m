From: "blakesmith" <blakesmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotosocial: skip more flakey tests
Date: Fri, 15 Mar 2024 19:16:26 +0000
Message-ID: <296069.rc1526728097@nixpkgs.nixlore.dev>
In-Reply-To: <296069.rc1526720341@nixpkgs.nixlore.dev>
References: <296069@nixpkgs.nixlore.dev> <296069.rc1526720341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296069#discussion_r1526728097
X-GitHub-Login: blakesmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gotosocial/default.nix b/pkgs/servers/gotosocial/default.nix
> @@ -43,8 +43,17 @@ buildGoModule rec {
> [...]
>  
> -  # flaky test
> -  checkFlags = [ "-skip=^TestPage/minID,_maxID_and_limit_set$" ];
> +  checkFlags =
> +    let
> +      # flaky / broken tests
> +      skippedTests = [
> +        "TestPage/minID,_maxID_and_limit_set"

Done! Updated.
