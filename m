From: "Lindenk" <Lindenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: change `cfg.database.createDatabase` default from `true` to `false`
Date: Wed, 04 Jun 2025 18:27:32 +0000
Message-ID: <413498.c2940997393@nixpkgs.nixlore.dev>
In-Reply-To: <413498@nixpkgs.nixlore.dev>
References: <413498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413498#issuecomment-2940997393
X-GitHub-Login: Lindenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose that solves the biggest issue here. It might also be worth producing a warning if both `host` and `createDatabase` are set as it's likely an error to manually configure a remote host and also have a local database automatically created (for instance, if forgejo is configured for a low resource system like an RPi, the user might have been trying to avoid hosting too much on it)
