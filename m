From: "xieve" <xieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SearXNG service: environmentFile is not effective for uWSGI vassal
Date: Sat, 02 Mar 2024 18:55:01 +0000
Message-ID: <292652.c1974878095@nixpkgs.nixlore.dev>
In-Reply-To: <292652@nixpkgs.nixlore.dev>
References: <292652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292652#issuecomment-1974878095
X-GitHub-Login: xieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also use git-crypt and to do this I have set `settings.server.secret_key = "@SEARXNG_SECRET@"`.
>
> Anyway, I agree it make sense to import the environment into uwsgi, but I'm not sure how. Using the systemd environment file works but would expose the secrets to all other vassals, and reading the file into searx.env would copy the secrets to the Nix store; so both options are unsafe.

Fair. uWSGI also has an [envdir option](https://uwsgi-docs.readthedocs.io/en/latest/Options.html#envdir), [here](http://cr.yp.to/daemontools/envdir.html) is the format spec for that. The searx-init script could have a small section that converts from systemd's EnvironmentFile style to envdir. Maybe something like:
```bash
(
  umask 077
  mkdir -p "${runDir}/env"
  # read will parse POSIX backslashes, like (probably similar to) systemd
  while read line; do
    name=$(cut -d '=' -f 1 <<< "$line")
    # sed removes leading and trailing quotes, if present
    value=$(cut -d '=' -f 2- <<< "$line" | sed -e "s/^[\"']//" -e "s/[\"']$//")
    echo "$value" > "${runDir}/env/$name"
  done <"${environmentFile}"
)
```
I'm not sure whether this will do all the edge cases correctly, but it should be fine most of the time.

Alternatively, searx-init could parse the output from `printenv` and put that into an envdir.
