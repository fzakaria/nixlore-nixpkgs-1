From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: freebsd13 -> freebsd
Date: Tue, 30 Apr 2024 16:34:47 +0000
Message-ID: <308032.c2085907651@nixpkgs.nixlore.dev>
In-Reply-To: <308032@nixpkgs.nixlore.dev>
References: <308032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308032#issuecomment-2085907651
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The decision to use FreeBSD and to remove the version number were very practical.

Removing the version number removes a lot of manual work adding new platforms, and it's not even that useful: if you're worried about forward compatibility than a binary built for 13.2-RELEASE isn't guaranteed to run on 13.0-RELEASE.

NetBSD can't easily support sandboxed builders, so if we wanted pure native builds we'd have to figure out how to do something weird (maybe boot a vm for each derivation off virtio-9p of that's possible?). FreeBSD makes this relatively easy with jails.
