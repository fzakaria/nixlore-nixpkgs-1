From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coq-modules: avoid top-level `with ...;` expressions
Date: Mon, 25 Mar 2024 20:58:06 +0000
Message-ID: <299010.rc1538231861@nixpkgs.nixlore.dev>
In-Reply-To: <299010.patch.e8955041c3a1@nixpkgs.nixlore.dev>
References: <299010@nixpkgs.nixlore.dev> <299010.patch.e8955041c3a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299010#discussion_r1538231861
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/mathcomp-analysis/default.nix b/pkgs/development/coq-modules/mathcomp-analysis/default.nix
> @@ -28,7 +45,7 @@ let
>    release."0.3.1".sha256 = "1iad288yvrjv8ahl9v18vfblgqb1l5z6ax644w49w9hwxs93f2k8";
>    release."0.2.3".sha256 = "0p9mr8g1qma6h10qf7014dv98ln90dfkwn76ynagpww7qap8s966";
>  
> -  defaultVersion = with versions; lib.switch [ coq.version mathcomp.version ]  [

Yeah, so that's one of these cases where I doubt this needs to be touched. But the new thing is not clearly worse, and it does have the advantage that symbol origins are unambiguous. And code owners are free to partially revert changes that may stand in the way of maintenance. At the very least it may spark a hopefully productive debate around best practices.
