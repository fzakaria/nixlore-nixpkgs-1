From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: ignore SUDO_USER
Date: Mon, 12 Aug 2024 00:15:26 +0000
Message-ID: <331741.c2282940795@nixpkgs.nixlore.dev>
In-Reply-To: <331741@nixpkgs.nixlore.dev>
References: <331741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331741#issuecomment-2282940795
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes `run0 nixos-rebuild switch` which otherwise broken, as it sets `SUDO_USER` in the environment.

I think the `useSudo` check in `buildHostCmd` is redundant after this change, or am I not reading it correctly?
