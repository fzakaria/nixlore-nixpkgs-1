From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: Add localRootDir to ReadWritePaths
Date: Mon, 08 Apr 2024 12:54:16 +0000
Message-ID: <298892.c2042683630@nixpkgs.nixlore.dev>
In-Reply-To: <298892@nixpkgs.nixlore.dev>
References: <298892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298892#issuecomment-2042683630
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change cause the unit to fail as systemd wants to link the `data` directory which may not exist on installations using S3 for storage.
> 
> ```
> outline.service: Failed to set up mount namespacing: /run/systemd/mount-rootfs/var/lib/outline/data: No such file or directory
> outline.service: Failed at step NAMESPACE spawning /nix/store/3h3xc68ly7qh8nd2azp2lbd7pdw0zmpl-unit-script-outline-pre-start/bin/outline-pre-start: No such file or directory
> ```

Ooof. Should I mkIf it?
