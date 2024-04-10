From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: don't use `services.postgresql.initialScript` in setup example
Date: Wed, 10 Apr 2024 08:34:59 +0000
Message-ID: <302586.rc1559065948@nixpkgs.nixlore.dev>
In-Reply-To: <302586.rc1558228813@nixpkgs.nixlore.dev>
References: <302586@nixpkgs.nixlore.dev> <302586.rc1558228813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302586#discussion_r1559065948
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.md b/nixos/modules/services/matrix/synapse.md
> @@ -18,7 +18,27 @@ around Matrix.
> [...]
> +
> +Before you deploy synapse server, you'll need to set up a postgresql database.
> +For that, please make sure that postgresql is running and the following
> +SQL statements to create a user & database called `matrix-synapse` were
> +executed before synapse starts up:
> +
> +```sql
> +CREATE ROLE "matrix-synapse" WITH LOGIN PASSWORD 'synapse';

Good catch! Interestingly, the example below does what I'd expect it to do, i.e. being a minimal example with the DB on the same machine and socket auth.

So no idea why it was there, will remove it.
