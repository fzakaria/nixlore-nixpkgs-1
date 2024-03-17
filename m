From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 17:01:25 +0000
Message-ID: <296581.rc1527562907@nixpkgs.nixlore.dev>
In-Reply-To: <296581.rc1527459298@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev> <296581.rc1527459298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581#discussion_r1527562907
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper/default.nix b/pkgs/build-support/setup-hooks/make-binary-wrapper/default.nix
> @@ -10,7 +10,7 @@
>  
>  makeSetupHook {
>    name = "make-binary-wrapper-hook";
> -  propagatedBuildInputs = [ dieHook ];
> +  propagatedBuildInputs = [ dieHook cc ];

Yes, the tests and several normal packages use makeBinaryWrapper in runCommand. This was a simpler change than making all of them runCommandCC
