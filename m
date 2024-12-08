From: "Lyamc" <Lyamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hickory-dns failing due to missing config options and defaults
Date: Sun, 08 Dec 2024 10:02:52 +0000
Message-ID: <362891.c2525569170@nixpkgs.nixlore.dev>
In-Reply-To: <362891@nixpkgs.nixlore.dev>
References: <362891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362891#issuecomment-2525569170
X-GitHub-Login: Lyamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The standard in this case is that there would be several zone files in `/var/lib/hickory-dns/default`, which were included up above, that would be available to selectively use in the config.

According to the example config they have, those defaults should exist and be enabled in pretty much every case.

Any user configurations are typically placed in either `/var/lib/hickory-dns` or some subfolder in there, but the config does allow for absolute paths per-zone. I figured that we'd want to stick with that default but I'm not sure if there's a good way for a user to create the zone files within configuration.nix

---

Thanks, I'll give #363001 a shot once I figure out how to use it 😆 

---

The SSL key thing is more of a minor point but in order to do some of the TLS stuff some keys have to be generated, and I imagine that would have to be handled in here, but that can be an issue for someone else 😉
