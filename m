From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Sun, 07 Jul 2024 15:27:15 +0000
Message-ID: <299309.c2212485354@nixpkgs.nixlore.dev>
In-Reply-To: <299309@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#issuecomment-2212485354
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hatch01
> Hi, are you using the log.file_path parameter.
> Because in my installation, setting it to "/var/log/authelia/authelia.log" just make authelia crashing:

The authelia instance `services.authelia.<name>` declares in its systemd settings the state directory `/var/lib/authelia-<name>` (and not `/var/lib/authelia`). Changing the  `log.file_path` to point to the correct directory should probably solve your problem.
