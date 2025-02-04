From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add authKeyParameters
Date: Tue, 04 Feb 2025 20:13:18 +0000
Message-ID: <338505.c2634964074@nixpkgs.nixlore.dev>
In-Reply-To: <338505@nixpkgs.nixlore.dev>
References: <338505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338505#issuecomment-2634964074
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to change the use `$(cat ${cfg.authKeyFile})` because this actually ends up leaking the content of the key file in the logs if there is an error.
