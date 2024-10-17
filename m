From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: let systemd setup /etc/machine-id
Date: Thu, 17 Oct 2024 11:46:06 +0000
Message-ID: <327552.c2419304623@nixpkgs.nixlore.dev>
In-Reply-To: <327552@nixpkgs.nixlore.dev>
References: <327552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327552#issuecomment-2419304623
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the solution here is to add an empty /etc/machine-id to the EROFS

Probably can also be done via `environment.etc` and `uninitialized` as content. If /etc is mutable systemd will then just write the generated ID on top.
