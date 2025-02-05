From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: check if ownership of datadir and config is correct
Date: Wed, 05 Feb 2025 12:52:29 +0000
Message-ID: <379581.r2595695318@nixpkgs.nixlore.dev>
In-Reply-To: <379581@nixpkgs.nixlore.dev>
References: <379581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379581#pullrequestreview-2595695318
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

hi, i am currently bind-mounting /var/lib/nextcloud/data to a folder on a samba share. the nextcloud service has write access to the folder but the folder itself is owned by another user. this PR would make my use case unusable. for `config` this would be ok for me, for `data` it would fail unfortunately.

What would work for me is a flag to disable this check, e.g.:
services.nextcloud.sanityCheck = default true; # "only disable this if you know what you are doing"
