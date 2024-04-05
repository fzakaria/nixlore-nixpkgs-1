From: "nbdd0121" <nbdd0121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolvconf: add `::1` as local dns resolver
Date: Fri, 05 Apr 2024 10:15:36 +0000
Message-ID: <296159.c2039422294@nixpkgs.nixlore.dev>
In-Reply-To: <296159@nixpkgs.nixlore.dev>
References: <296159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296159#issuecomment-2039422294
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing seems wrong initially, but apparently according to https://unix.stackexchange.com/questions/441440/how-to-specify-more-than-one-dns-in-resolvconf-conf, resolvconf.conf is a shell script so this means that the later option just overrides `127.0.0.1`.

If IPv6 is supported then the line needs to look like `name_servers='127.0.0.1 ::1'`
