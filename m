From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: move Kerberos support into a dedicated package
Date: Fri, 12 Apr 2024 20:27:00 +0000
Message-ID: <302688.rc1563160239@nixpkgs.nixlore.dev>
In-Reply-To: <302688.rc1562164492@nixpkgs.nixlore.dev>
References: <302688@nixpkgs.nixlore.dev> <302688.rc1562164492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302688#discussion_r1563160239
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -385,6 +385,20 @@ in
>                  Specifies whether keyboard-interactive authentication is allowed.
>                '';
>              };
> +            KerberosAuthentication = mkOption {

I mainly added them to be able to use them in the assertions. Changed that in the latest version of the patch to directly check the final config file (and I do not want to break existing config that might have set something lik e `KerberosAuthentication = "yes"`).
