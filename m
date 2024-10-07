From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgmq: init at 1.4.4
Date: Mon, 07 Oct 2024 23:28:23 +0000
Message-ID: <346486.rc1790999731@nixpkgs.nixlore.dev>
In-Reply-To: <346486.patch.7985f2737e61@nixpkgs.nixlore.dev>
References: <346486@nixpkgs.nixlore.dev> <346486.patch.7985f2737e61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346486#discussion_r1790999731
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgmq.nix b/pkgs/servers/sql/postgresql/ext/pgmq.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Lightweight message queue like AWS SQS and RSMQ but on Postgres";
> +    homepage = "https://tembo.io/pgmq";
> +    maintainers = with maintainers; [ takeda ];
> +    platforms = postgresql.meta.platforms;
> +    license = licenses.postgresql;
> +  };

```suggestion
  meta = {
    description = "Lightweight message queue like AWS SQS and RSMQ but on Postgres";
    homepage = "https://tembo.io/pgmq";
    maintainers = with lib.maintainers; [ takeda ];
    platforms = postgresql.meta.platforms;
    license = lib.licenses.postgresql;
  };
```
See: #208242
