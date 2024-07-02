From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] vcpkg{,-tool}: miscellaneous fixups
Date: Tue, 02 Jul 2024 12:26:27 +0000
Message-ID: <323866.c2203032390@nixpkgs.nixlore.dev>
In-Reply-To: <323866@nixpkgs.nixlore.dev>
References: <323866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323866#issuecomment-2203032390
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@h7x4 This is a breaking change indeed, but I'm open to not break too much if there's benefit. The magic flags seems okay to me. It's not too magic, it just let the users override default locations we set up for them.

Also if `vcpkg-tool` is wrapped by default, I would also provide `vcpkg-tool-unwrapped`, as with other build tools that have a wrapper

For example, I might type such command to manage a private registry:
```
vcpkg --x-builtin-ports-root=./ports --x-builtin-registry-versions-dir=./versions x-add-version --all --verbose
```

Having a unwrapped version would make sense for such scripts
