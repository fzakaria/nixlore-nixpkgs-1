From: "imlonghao" <imlonghao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgmatic service cannot find cat or pg_dump
Date: Sun, 04 Aug 2024 03:53:43 +0000
Message-ID: <329602.c2267288262@nixpkgs.nixlore.dev>
In-Reply-To: <329602@nixpkgs.nixlore.dev>
References: <329602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329602#issuecomment-2267288262
X-GitHub-Login: imlonghao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as both cat and pg_dump are present on the system, and I can run

As I know, NixOS package doesn't use your `environment.systemPackages` settings, which mean what you can use in your shell environment doesn't mean the package can use.

User can use `cat` and whatever command they like in `encryption_passcommand`, I can't put everything in `propagatedBuildInputs`.

So my suggestion is to use the `${pkgs.xxx}/bin/xxx` format when using a command provided by other packages.

As for your pg_dump command not found, I suggest change it into

```
      postgresql_databases = [{
        name = "foodb";
        username = "postgres";
        # "custom" allows us to use pg_restore (and borgmatic) to restore the
        # database
        format = "custom";
        # Compression is handled by borg
        options = "--compress=0";
+       pg_dump_command = "${pkgs.postgresql}/bin/pg_dump";
      }];
```

> I also noticed that borgmatics default value for source_directories, null, causes an error when the borgmatic service is run.

Good caught, I will file a PR to change the default value.
