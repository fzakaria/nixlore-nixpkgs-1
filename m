From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Mon, 24 Mar 2025 23:09:46 +0000
Message-ID: <372170.c2749596863@nixpkgs.nixlore.dev>
In-Reply-To: <372170@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#issuecomment-2749596863
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i had some motivation to play with this branch on the weekend so i tried to implement a backend for a different service manager than `systemd`

i guess a little bit of work would need to be done to actually make this code service manager agnostics - my assumptions about this code and making it service manager agnostic are:

- the `ghostunnel/service.nix` file includes `systemd` units unconditionally - the entire `systemd` config should eventually be guarded off by an if statement so there isn't `systemd` config in my non `systemd` backend, right?
- the `ghostunnel/service.nix` uses `systemd` specific stuff like `$CREDENTIALS_DIRECTORY` in the generic `process.executable` option - that should also be guarded off by an if statement, right?

---

overall the process was very simple and took me under 30 minutes to integrate this into the service manager i was using... so i feel fairly positive about this PR now - i will reiterate though, i just wish that someone in the community would implement at least one of my checklist items to show interest... not everything needs to rest on the shoulders of @roberth, right? :sweat_smile:
