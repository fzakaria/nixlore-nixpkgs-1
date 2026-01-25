From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: earlyoom: not notifying with enableNotifications
Date: Sun, 25 Jan 2026 16:13:57 +0000
Message-ID: <374959.c3796883407@nixpkgs.nixlore.dev>
In-Reply-To: <374959@nixpkgs.nixlore.dev>
References: <374959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374959#issuecomment-3796883407
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're not getting earlyoom notifications as a result, you can try `config.systemd.services.earlyoom.serviceConfig.DynamicUser = false` as in https://github.com/NixOS/nixpkgs/pull/375649 or dbus-broker instead of dbus.

The conflation of `$HOME` with root is strange since the quoted snippet just changes the systemd service for earlyoom. It's very strange that removing it fixed your issue.
