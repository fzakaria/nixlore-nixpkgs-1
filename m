From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: make db_path option writeable
Date: Mon, 16 Jun 2025 22:36:50 +0000
Message-ID: <407768.c2978373303@nixpkgs.nixlore.dev>
In-Reply-To: <407768@nixpkgs.nixlore.dev>
References: <407768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407768#issuecomment-2978373303
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about system-wide bind mounts? (`fileSystems."/path" = { device = "/persist/path"; options = [ "bind" ]; };`) They should also work for not-running-from-systemd situations.

That could work, but I'm worried about clobbering. Since the state directory is `/var/lib/kanidm/, adding a bind mount when `db_file` is set could create a situation where the new directory is mounted over top of existing files. While there isn't any real harm in that (the files are still intact), I would find it highly unintuitive as an end user who was unaware. In any case it wouldn't make the module any simpler, as unless the end user adds the bind mount manually, the module still requires a custom function to determine the parent directory of the DB.
