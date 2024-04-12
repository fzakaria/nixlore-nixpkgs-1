From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: move Kerberos support into a dedicated package
Date: Fri, 12 Apr 2024 20:46:14 +0000
Message-ID: <302688.rc1563183553@nixpkgs.nixlore.dev>
In-Reply-To: <302688.rc1562187400@nixpkgs.nixlore.dev>
References: <302688@nixpkgs.nixlore.dev> <302688.rc1562187400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302688#discussion_r1563183553
X-GitHub-Login: LeSuisse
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

Adding a warning that will force all users to do switch the package is more disruptive and users needing the Kerberos support they will continue to have the warning.

I adjusted the assertions to check the generated config so now we should also catch situations where the Kerberos/GSSAPI auth have been enabled in `extraConfig`. It means that building the configuration will throw an error if you also did not provide a package with the Kerberos support enabled. That should prevent users to be be locked out.

I'm not going to touch PAM at this stage, it likely far more usages than Kerberos and is also enabled by default in the current config:
https://github.com/NixOS/nixpkgs/blob/1042fd8b148a9105f3c0aca3a6177fd1d9360ba5/nixos/modules/services/networking/ssh/sshd.nix#L641
