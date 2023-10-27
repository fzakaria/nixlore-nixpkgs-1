From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] certspotter: init at 0.17.0; nixos/certspotter: init
Date: Fri, 27 Oct 2023 18:22:51 +0000
Message-ID: <262915.rc1374911037@nixpkgs.nixlore.dev>
In-Reply-To: <262915.rc1368648731@nixpkgs.nixlore.dev>
References: <262915@nixpkgs.nixlore.dev> <262915.rc1368648731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262915#discussion_r1374911037
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -356,6 +356,7 @@ in
>        rstudio-server = 324;
>        localtimed = 325;
>        automatic-timezoned = 326;
> +      certspotter = 327;

(Note that using `StateDirectory` causes UID stability across e.g. disabling and re-enabling of the service in NixOS configuration to not be a source of issues, due to systemd updating permissions of the directory and its contents. Users of this module who need to have e.g. directories for use by hooks can use `systemd.tmpfiles` to get the same result for those directories.)
