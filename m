From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions-gui: init at 0.4.4
Date: Tue, 26 Mar 2024 20:13:31 +0000
Message-ID: <269518.c2021379206@nixpkgs.nixlore.dev>
In-Reply-To: <269518@nixpkgs.nixlore.dev>
References: <269518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269518#issuecomment-2021379206
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyways, I realize that because this is started as a systemd service, it has no idea about `$PATH` so it can't open apps without full paths to them, which is not the most convenient thing.

Try setting `environment.PATH = mkForce null;` in the service. It's NixOS that overrides it by default, user services usually inherit the environment.
