From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: remove explicit tmpfiles invocation
Date: Wed, 29 Nov 2023 11:00:01 +0000
Message-ID: <269983.c1831673341@nixpkgs.nixlore.dev>
In-Reply-To: <269983@nixpkgs.nixlore.dev>
References: <269983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269983#issuecomment-1831673341
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any services with `Requires=systemd-tmpfiles-setup.service` and `After=systemd-tmpfiles-setup.service` will be stopped. A) Will they be started again when switch-to-configuration starts things? B) Will the interruption of their execution be a problem?

This is the reason we need this though. More concretely, for the perlless activation, tmpfiles needs to run after sysusers (which it naturally is ordered after) to create files with the correct owners.
