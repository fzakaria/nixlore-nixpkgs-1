From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: make db_path option writeable
Date: Wed, 04 Jun 2025 02:14:04 +0000
Message-ID: <407768.c2938084754@nixpkgs.nixlore.dev>
In-Reply-To: <407768@nixpkgs.nixlore.dev>
References: <407768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407768#issuecomment-2938084754
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What exactly do you mean about StateDirectory?

It lets a module provision a state directory without much fuss and in a way that works for most users.

> That's what I've done as a temporary solution

I think that is actually a great permanent solution. It allows keeping modules lean and simple, while allowing all the needed flexibility of choosing where things get stored in the end. It has just become a standard pattern for me to mount ZFS datasets as required and systemd supports that really well:

> Units with WorkingDirectory=, RootDirectory=, RootImage=, RuntimeDirectory=, StateDirectory=, CacheDirectory=, LogsDirectory= or ConfigurationDirectory= set automatically gain dependencies of type Requires= and After= on all mount units required to access the specified paths. This is equivalent to having them listed explicitly in RequiresMountsFor=.

https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html
