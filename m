From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `xdg-desktop-portal.service` started without required environment variables on login
Date: Sun, 11 Feb 2024 09:33:00 +0000
Message-ID: <279434.c1937491841@nixpkgs.nixlore.dev>
In-Reply-To: <279434@nixpkgs.nixlore.dev>
References: <279434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279434#issuecomment-1937491841
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's exactly as you say. The variables do get imported into the systemd user environment, the `xdg-desktop-portal` service just seems to be started before that happens. Restarting it resolves the issue. Not quite sure how to get the service started at the right time, but I'll have a look again some time soon.
