From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: move Kerberos support into a dedicated package
Date: Fri, 12 Apr 2024 08:07:05 +0000
Message-ID: <302688.rc1562187400@nixpkgs.nixlore.dev>
In-Reply-To: <302688.patch.9a45929ac7fb@nixpkgs.nixlore.dev>
References: <302688@nixpkgs.nixlore.dev> <302688.patch.9a45929ac7fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302688#discussion_r1562187400
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -22,7 +22,7 @@
>  , pam
>  , libredirect
>  , etcDir ? null
> -, withKerberos ? true
> +, withKerberos ? false

This is a breaking change. Users who upgrade might be left unable to SSH in. Is there a gentler way we can introduce this?

Maybe keep withKerberos enabled by default for now, but add a warning that in 6 months (or so), Kerberos support will be opt-in? Or is there a good way we can detect Kerberos usage?

If we were to go down the gentler warning approach, it'd be good to bundle that with removing PAM too (to avoid warning fatigue).

Steps/timeline on introducing a warning would be:
* [Now] Introduce `pkgs.opensshMinimal` with Kerberos (and PAM?) disabled
* [Now] Warn if `programs.ssh.package == pkgs.openssh`, unless an override option is set.
* [After NixOS 25.04 is release, to allow one full release cycle] Change default `programs.ssh.package` to `pkgs.opensshMinimal`. Remove warning.

That's lengthy/onerous, but would avoid users potentially being remotely locked out, which is very disruptive.
