From: "Richienb" <Richienb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playit: init at 0.15.26
Date: Fri, 17 Jan 2025 08:47:40 +0000
Message-ID: <294103.c2597721560@nixpkgs.nixlore.dev>
In-Reply-To: <294103@nixpkgs.nixlore.dev>
References: <294103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294103#issuecomment-2597721560
X-GitHub-Login: Richienb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we also define this as a service?

Meanwhile, I'm doing this in my `home.nix`:

```nix
	systemd.user.services.playit = {
		Unit = {
			description = "PlayIt";
		};

    Install = {
			WantedBy = [ "multi-user.target" ];
    };

    Service = {
			ExecStart = ''
				${pkgs.lib.getExe playit} --stdout --secret_wait start
			'';
		};
	};
```
