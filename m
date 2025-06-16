From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: make db_path option writeable
Date: Mon, 16 Jun 2025 06:10:19 +0000
Message-ID: <407768.c2975223824@nixpkgs.nixlore.dev>
In-Reply-To: <407768@nixpkgs.nixlore.dev>
References: <407768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407768#issuecomment-2975223824
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * I thought more about using `BindPaths` as mentioned above, setting the option in the toml file to `/var/lib/kanidm/kanidm.db` unconditionally, so that `BindPaths` could mount the user specified directory on top - but realized that in doing so, the config file in `/etc/` would not point to the correct location when the unit is stopped - this matters because `kanidmd domain upgrade-check` is run outside of the systemd unit, and accesses the database using the path in the config file
> 
> 
> Let me know what your thoughts are!

What about system-wide bind mounts? (`fileSystems."/path" = { device = "/persist/path"; options = [ "bind" ]; };`) They should also work for not-running-from-systemd situations.
