From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: remove explicit tmpfiles invocation
Date: Wed, 29 Nov 2023 04:00:06 +0000
Message-ID: <269983.c1831179933@nixpkgs.nixlore.dev>
In-Reply-To: <269983@nixpkgs.nixlore.dev>
References: <269983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269983#issuecomment-1831179933
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should have looked at this earlier. This is potentially problematic. Any services with `Requires=systemd-tmpfiles-setup.service` and `After=systemd-tmpfiles-setup.service` will be stopped. A) Will they be started again when switch-to-configuration starts things? B) Will the interruption of their execution be a problem?
