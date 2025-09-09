From: "jmholla" <jmholla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maximum allocated gid is 999
Date: Tue, 09 Sep 2025 17:58:11 +0000
Message-ID: <318025.c3271741607@nixpkgs.nixlore.dev>
In-Reply-To: <318025@nixpkgs.nixlore.dev>
References: <318025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318025#issuecomment-3271741607
X-GitHub-Login: jmholla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ignore my last comment. The UID issue is being fixed by [this PR](https://github.com/NixOS/nixpkgs/pull/437903).

The GID issue is because IDs are provisioned between 999 and 400 counting backwards. It's weird though, [shadow.nix makes a distinction between "system" and "normal" groups](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/shadow.nix#L101-L123), but there's no option to differentiate your group between the two (and I don't think there's an actual distinction in Linux), and the perl script in question only knows how to make these "system" groups.
