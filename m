From: "akho" <akho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Mon, 21 Oct 2024 13:16:47 +0000
Message-ID: <344300.rc1808806725@nixpkgs.nixlore.dev>
In-Reply-To: <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev> <344300.patch.2d4b7ce5e5ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#discussion_r1808806725
X-GitHub-Login: akho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.md b/nixos/modules/services/web-apps/immich.md
> @@ -26,4 +26,238 @@ Using the following configuration you can setup a basic installation of Immich:
> [...]
> +Once the above statements have been executed, you may exit the
> +interactive `psql` console by entering `\q` or pressing `Ctrl + D`.
> +
> +Now we can import the modified database dump using the following
> +command:
> +
> +```console
> +# sudo -u postgres psql immich < ./immich-final.sql

If run like this, the immich user will not have any privileges on the new database objects. I had to run

```sql
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO immich;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA vectors TO immich;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO immich;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA vectors TO immich;
```

after the import.
