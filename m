From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/switch-to-configuration: add sysinit-reactivation.target
Date: Tue, 26 Dec 2023 18:26:30 +0000
Message-ID: <271067.c1869705658@nixpkgs.nixlore.dev>
In-Reply-To: <271067@nixpkgs.nixlore.dev>
References: <271067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271067#issuecomment-1869705658
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With the changes I propose, you can indeed order this correctly but you'd need to add the dependency to local-fs.target as described in the docs.

I'm afraid, that simply making systemd-tmpfiles dependent on FS mounts will potentially introduce locking of OS booting, e.g. if some non-crucial external FS is unavailable. It seems running systemd-tmpfiles is mandatory for OS internals, even systemd itself to work properly.
Maybe in order to circumvent locking of OS booting entirely we need to use `--exclude-prefix=PATH` option to ignore non-system rules and use `--prefix=PATH` for _additional_ runs of `systemd-tmpfiles`. Thus, being more granular in dependencies. But I'm not sure whether it is the right approach.
