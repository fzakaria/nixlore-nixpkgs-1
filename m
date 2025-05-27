From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-stage-1: Mount /sysroot/run with rbind
Date: Tue, 27 May 2025 20:26:12 +0000
Message-ID: <411514.rc2110153594@nixpkgs.nixlore.dev>
In-Reply-To: <411514.patch.dcbc7c791fe5@nixpkgs.nixlore.dev>
References: <411514@nixpkgs.nixlore.dev> <411514.patch.dcbc7c791fe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411514#discussion_r2110153594
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1291,6 +1291,7 @@ in
>    systemd-confinement = handleTest ./systemd-confinement { };
>    systemd-coredump = runTest ./systemd-coredump.nix;
>    systemd-cryptenroll = runTest ./systemd-cryptenroll.nix;
> +  systemd-credentials-cmdline = runTest ./systemd-credentials-cmdline.nix;

can you add this to the import list in `passthru.tests` in the systemd derivation itself?
