From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add postgresql wal2json test
Date: Tue, 28 May 2024 15:19:05 +0000
Message-ID: <315095.rc1617496905@nixpkgs.nixlore.dev>
In-Reply-To: <315095.patch.554ec1c0f044@nixpkgs.nixlore.dev>
References: <315095@nixpkgs.nixlore.dev> <315095.patch.554ec1c0f044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315095#discussion_r1617496905
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql-wal2json.nix b/nixos/tests/postgresql-wal2json.nix
> @@ -0,0 +1,53 @@
> [...]
> +      machine.succeed(
> +          "cp ${./postgresql/wal2json/example3.sql} /tmp/example3.sql"
> +      )
> +      machine.succeed(
> +          "sudo -u postgres psql -qAt -f /tmp/example3.sql postgres > /tmp/example3.out"
> +      )
> +      machine.succeed(
> +          "diff ${./postgresql/wal2json/example3.out} /tmp/example3.out"

Is the output stable?
