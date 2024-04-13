From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: move Kerberos support into a dedicated package
Date: Sat, 13 Apr 2024 04:47:36 +0000
Message-ID: <302688.rc1563691430@nixpkgs.nixlore.dev>
In-Reply-To: <302688.rc1562187400@nixpkgs.nixlore.dev>
References: <302688@nixpkgs.nixlore.dev> <302688.rc1562187400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302688#discussion_r1563691430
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

> I adjusted the assertions to check the generated config so now we should also catch situations where the Kerberos/GSSAPI auth have been enabled in extraConfig. It means that building the configuration will throw an error if you also did not provide a package with the Kerberos support enabled. That should prevent users to be be locked out.

Nice!
