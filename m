From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: fix coturn configuration
Date: Sun, 17 Nov 2024 20:12:53 +0000
Message-ID: <356267.c2481530784@nixpkgs.nixlore.dev>
In-Reply-To: <356267@nixpkgs.nixlore.dev>
References: <356267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356267#issuecomment-2481530784
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not possible, as coturn does not expand environment variables, and $CREDENTIALS_DIRECTORY is not static (Well, currently it is, but systemd advises not to hardcode its current value).

It would be probably better to move acme configuration directly to coturn module, but this PR is for quick and easy fix of functionality that is broken right now.
