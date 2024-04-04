From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simple64: init at 2024.09.1; simple64-netplay-server: init at 2024.06.1
Date: Thu, 04 Apr 2024 14:13:08 +0000
Message-ID: <301287.c2037329042@nixpkgs.nixlore.dev>
In-Reply-To: <301287@nixpkgs.nixlore.dev>
References: <301287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301287#issuecomment-2037329042
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also added the netplay server to this PR, was trivial to package

Trying to test server host & join. I get this when trying to host: `GUI Error: couldn't open ROM file '/&home/keenan/Games/Super Mario 64 (USA).z64' for reading.` The ROM works just fine with File --> Open ROM. [Here's the code snippet from source](https://github.com/simple64/simple64/blob/bd5f4f35ccd0d4d7fc603078f4e46ca4e538feb6/simple64-gui/interface/common.cpp#L191). Dunno why it's getting the ampersand, flatpak version working fine.

These scenarios are working currently:
- nix server host / flatpak client joins (local machine)
- nix server host / flatpak client joins (intranet machine) (Need TCP-UDP 45000-45010 open on server if using a firewall)

These scenarios aren't working currently
- nix server host / nix client joins (local machine)
- nix server host / nix client joins (intranet machine)

These scenarios haven't been tested yet:
- nix server host / nix client joins (internet machine)
- nix server host / flatpak client joins (internet machine)
- podman server host (probably won't test this)
