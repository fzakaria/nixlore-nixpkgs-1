From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: move paperless-manage to proper systemPackage
Date: Thu, 27 Feb 2025 20:43:20 +0000
Message-ID: <367496.c2689070393@nixpkgs.nixlore.dev>
In-Reply-To: <367496@nixpkgs.nixlore.dev>
References: <367496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367496#issuecomment-2689070393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also why in the world are we running `sudo` in a systemd service that can arbitrarily set the user? Shouldn't we figure out why it's running as root in the first place when `serviceConfig.User` is already set?

We are not doing that. Please check the code correctly. We are switching the user if it doesn't match what we expect which is only the case when running interactively. Also sudo will fail because we don't have a pty.
