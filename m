From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: exit early if /dev/vhost-vsock isn't available
Date: Mon, 12 May 2025 13:39:07 +0000
Message-ID: <406455.rc2084702013@nixpkgs.nixlore.dev>
In-Reply-To: <406455.patch.c6978e8a58ff@nixpkgs.nixlore.dev>
References: <406455@nixpkgs.nixlore.dev> <406455.patch.c6978e8a58ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406455#discussion_r2084702013
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
> @@ -75,6 +75,12 @@ An SSH-based backdoor to log into machines can be enabled with
>  }
>  ```
>  
> +::: {.warning}
> +Setting `sshBackdoor.enable = true;` is __only__ supported for interactive debugging!
> +Running a test in a sandbox with this will fail because `/dev/vhost-vsock` isn't available
> +in the sandbox.

please add the information or example that users can simply add this attribute only in the driverInteractive sub attribute, so it's automatically only enabled for interactive runs. Many many people don't know about this because documentation readers are still rare.
