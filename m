From: "thatsmydoing" <thatsmydoing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Certmgr fixes
Date: Wed, 05 Feb 2025 20:08:02 +0000
Message-ID: <379688.rc1943599513@nixpkgs.nixlore.dev>
In-Reply-To: <379688@nixpkgs.nixlore.dev>
References: <379688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379688#discussion_r1943599513
X-GitHub-Login: thatsmydoing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cfssl.nix b/nixos/tests/cfssl.nix
> @@ -22,7 +22,7 @@ import ./make-test-python.nix (
>            serviceConfig = {
>              User = "cfssl";
>              Type = "oneshot";
> -            WorkingDirectory = config.services.cfssl.dataDir;
> +            inherit (config.systemd.services.cfssl.serviceConfig) WorkingDirectory StateDirectory StateDirectoryMode;

This isn't actually necessary for the test to pass but I figured I'd fix it as well.
