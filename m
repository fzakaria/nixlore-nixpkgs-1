From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: fix loading of project-specific .Rprofile
Date: Sat, 15 Feb 2025 19:38:48 +0000
Message-ID: <382071.r2619484232@nixpkgs.nixlore.dev>
In-Reply-To: <382071@nixpkgs.nixlore.dev>
References: <382071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382071#pullrequestreview-2619484232
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reproduced the bug, then used the fixed version of RStudio.

If local Rprofile was present, it was loaded, otherwise the profile from the user's home was loaded. Just like with the rWrapper. That part looks good.

However, with rstudioServerWrapper, I always got the user .Rprofile, and never the local one. It may be because of the way I start rstudio server:

`rserver  --server-user kupac  --auth-none 1 --server-daemonize 1 --www-port 8787 --server-data-dir ~/.local/rstudio --server-pid-file ~/.local/rstudio/rstudio.pid   --database-config-file ~/.config/rstudio/db.conf`
