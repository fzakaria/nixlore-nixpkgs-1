From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing user service doesn't inherit system options
Date: Sat, 31 Aug 2024 10:11:23 +0000
Message-ID: <338480.c2322851244@nixpkgs.nixlore.dev>
In-Reply-To: <338480@nixpkgs.nixlore.dev>
References: <338480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338480#issuecomment-2322851244
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In short, you can't: the NixOS module only configures the system-wide service; the user service unit is provided by the upstream project and installed as-is. The latter is meant to be configured imperatively.

If you want you can run the system-wide service under your user and still configure declaratively from NixOS. home-manager has a syncthing module if you want to configure both independently.
