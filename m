From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixosTests.taskchampion-sync-server: init
Date: Tue, 13 Aug 2024 14:55:00 +0000
Message-ID: <318892.rc1715443995@nixpkgs.nixlore.dev>
In-Reply-To: <318892.rc1714623838@nixpkgs.nixlore.dev>
References: <318892@nixpkgs.nixlore.dev> <318892.rc1714623838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318892#discussion_r1715443995
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/taskchampion-sync-server.nix b/nixos/tests/taskchampion-sync-server.nix
> @@ -0,0 +1,48 @@
> [...]
> +        client.succeed("echo sync.server.client_id=${uuid} >> ~/.taskrc")
> +        client.succeed("echo sync.encryption_secret=${password} >> ~/.taskrc")
> +        client.succeed("task add hello world")
> +        client.succeed("task sync")
> +
> +        # Useful for debugging
> +        client.copy_from_vm("/root/.task", "client")
> +        server.copy_from_vm("${cfg.dataDir}", "server")

> Do we need to compare the copied data and somehow check for their equivalence?

The server's data and the client's data are not stored in the same format, so there is no natural way to compare between them...
