From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unicode-paracode: 2.9 -> 3.2.1, make it work with Python 3.13, add test
Date: Wed, 02 Jul 2025 11:55:43 +0000
Message-ID: <420887.rc2179864553@nixpkgs.nixlore.dev>
In-Reply-To: <420887.patch.71798e6078cf@nixpkgs.nixlore.dev>
References: <420887@nixpkgs.nixlore.dev> <420887.patch.71798e6078cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420887#discussion_r2179864553
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unicode-paracode/package.nix b/pkgs/by-name/un/unicode-paracode/package.nix
> @@ -9,31 +9,44 @@
> [...]
>    postInstall = ''
>      installManPage paracode.1 unicode.1
>    '';
>  
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    $out/bin/unicode --help

I'd prefer to not distract the public with the output of "unicode --help" in the check log and rather do without that line.
