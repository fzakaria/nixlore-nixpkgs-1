From: "imlonghao" <imlonghao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgmatic: allow running under different users
Date: Tue, 19 Dec 2023 14:46:12 +0000
Message-ID: <275323.c1862894195@nixpkgs.nixlore.dev>
In-Reply-To: <275323@nixpkgs.nixlore.dev>
References: <275323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275323#issuecomment-1862894195
X-GitHub-Login: imlonghao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, currently borgmatic service is running as root, but it seems to be difficult to add support for running as a custom user.

Now we have `services.borgmatic.settings` for `/etc/borgmatic/config.yaml` and `services.borgmatic.configurations.<name>` for `/etc/borgmatic.d/<name>.yaml`. When the borgmatic service runs, it runs both of them, due to the [per-application backups](https://torsion.org/borgmatic/docs/how-to/make-per-application-backups/)

Are you going to introduce another one, for example, `services.borgmatic.jobs.<name>`?

Doesn't it seem too duplicated? For one service, we have three-way to write the config, two the official way, one the Nix way.
