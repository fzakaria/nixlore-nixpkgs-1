From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Use secure default for `sshAgentAuth.authorizedKeysFiles`
Date: Sat, 30 Dec 2023 21:46:28 +0000
Message-ID: <277626.c1872612738@nixpkgs.nixlore.dev>
In-Reply-To: <277626@nixpkgs.nixlore.dev>
References: <277626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277626#issuecomment-1872612738
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't we also use `config.services.openssh.authorizedKeysFiles`?

No.  That's the current behaviour (and remains the default after #277620) but it's insecure-by-default:
`services.openssh.authorizedKeysFiles` contains `%h/.ssh/authorized_keys` which is user-writeable.

The reason this is a problem is explained (and illustrated with exploitation steps) in #31611

PS: In case that was unclear, this PR includes the commits that are in #277620, but only 24536c0c0884f694d987b4b445403daa492c7357 is new here.
