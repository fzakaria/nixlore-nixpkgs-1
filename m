From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SearXNG service: environmentFile is not effective for uWSGI vassal
Date: Fri, 01 Mar 2024 23:46:00 +0000
Message-ID: <292652.c1974087790@nixpkgs.nixlore.dev>
In-Reply-To: <292652@nixpkgs.nixlore.dev>
References: <292652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292652#issuecomment-1974087790
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also use git-crypt and to do this I have set `settings.server.secret_key = "@SEARXNG_SECRET@"`.

Anyway, I agree it make sense to import the environment into uwsgi, but I'm not sure how.
Using the systemd environment file works but would expose the secrets to all other vassals, and
reading the file into searx.env would copy the secrets to the Nix store; so both options are unsafe.
