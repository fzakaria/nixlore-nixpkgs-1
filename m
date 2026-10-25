From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_cc-wrapper:_use_64=E2=80=90bit_file_and_time_ty?= =?utf-8?q?pes_on_32=E2=80=90bit_platforms?=
Date: Sun, 25 Oct 2026 06:29:07 +0000
Message-ID: <420063.rc4369901136@nixpkgs.nixlore.dev>
In-Reply-To: <420063.patch.0fb84d30f8fa@nixpkgs.nixlore.dev>
References: <420063@nixpkgs.nixlore.dev> <420063.patch.0fb84d30f8fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420063#discussion_r4369901136
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -670,6 +670,12 @@ stdenvNoCC.mkDerivation {
>        + optionalString (!isArocc) ''
>          echo "-B${libc_lib}${libc.libdir or "/lib/"}" >> $out/nix-support/libc-crt1-cflags
>        ''
> +      # Hey, don’t merge this until Emily has written a really great
> +      # comment here. It would be so embarrassing. Seriously, do you
> +      # want this to end up in the Git log for all of eternity?

yes
