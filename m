From: "dsommers" <dsommers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Thu, 12 Sep 2024 15:50:48 +0000
Message-ID: <326623.c2346660621@nixpkgs.nixlore.dev>
In-Reply-To: <326623@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#issuecomment-2346660621
X-GitHub-Login: dsommers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Small status update: working on cleaning some stuff up ~and on checking of it is possible to use custom users and groups (so that two consecutive breakages can be omitted)~
> 
> UPD: custom user and group option seems to be untested in upstream and there seems to not be much need for it

I believe you're referring to the `openvpn_username` and `openvpn_group` settings via `meson configure`.  These are primarily for package maintainers.  I didn't want to hardcode `openvpn` into the main code base, in case some distributions would like to use a different user/group for OpenVPN - or even separate openvpn 2.x from openvpn3-linux.  Again, this is a setting targetting distribution packagers primarily - and it defaults to `openvpn`/`/openvpn`.
