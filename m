From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.syncthing-indicator: cannot find syncthing config
Date: Thu, 06 Mar 2025 16:57:51 +0000
Message-ID: <387334.c2704415226@nixpkgs.nixlore.dev>
In-Reply-To: <387334@nixpkgs.nixlore.dev>
References: <387334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387334#issuecomment-2704415226
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems `syncthing.service` was started too early. Managed to work around the problem to make the service wanted by `graphical-session.target` instead of `default.target`. It's still an isuue, as the user service provided by syncthing should be wanted by `default.target`, but maybe it's an upstream issue.
