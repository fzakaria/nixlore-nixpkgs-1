From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: deprecate lib.strings.{head,tail}
Date: Thu, 10 Apr 2025 04:36:03 +0000
Message-ID: <313144.rc2036478841@nixpkgs.nixlore.dev>
In-Reply-To: <313144.rc1614032977@nixpkgs.nixlore.dev>
References: <313144@nixpkgs.nixlore.dev> <313144.rc1614032977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313144#discussion_r2036478841
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -85,7 +94,7 @@ rec {
>      list:
>      if list == [] || length list == 1
>      then list
> -    else tail (lib.concatMap (x: [separator x]) list);
> +    else builtins.tail (lib.concatMap (x: [separator x]) list);

It'd still be nice to get rid of these confusing aliases since they don't work as expected (for their name/location). Could you let me know if there's anything else left to do here, @infinisil?
