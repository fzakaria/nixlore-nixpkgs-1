From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coq-modules: avoid top-level `with ...;` expressions
Date: Mon, 25 Mar 2024 21:00:59 +0000
Message-ID: <299010.rc1538235126@nixpkgs.nixlore.dev>
In-Reply-To: <299010.rc1538231861@nixpkgs.nixlore.dev>
References: <299010@nixpkgs.nixlore.dev> <299010.rc1538231861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299010#discussion_r1538235126
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/mathcomp-analysis/default.nix b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
> @@ -28,7 +45,7 @@ let
>    release."0.3.1".sha256 = "1iad288yvrjv8ahl9v18vfblgqb1l5z6ax644w49w9hwxs93f2k8";
>    release."0.2.3".sha256 = "0p9mr8g1qma6h10qf7014dv98ln90dfkwn76ynagpww7qap8s966";
>  
> -  defaultVersion = with versions; lib.switch [ coq.version mathcomp.version ]  [

I hope so. Note that this `lib` is the `extra-lib` -- it's `lib` with `coq` extras.
