From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi: fix mDNS name resolution
Date: Fri, 19 Jan 2024 00:34:00 +0000
Message-ID: <281819.c1899442629@nixpkgs.nixlore.dev>
In-Reply-To: <281819@nixpkgs.nixlore.dev>
References: <281819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281819#issuecomment-1899442629
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a commit to "git cherry-pick -x ..." instead?

Do you mean to cherry-pick it from the master branch? I did investigate that briefly, but the issue is that the config options have been changed. 23.11 has services.avahi.nssmdns but this does not exist in master. Master now has services.avahi.nssmdns4 and services.avahi.nssmdns6. Thus cherry-picking the commit from master would cause people's existing configuration to break.
