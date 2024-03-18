From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: remove hardcoded ntp servers
Date: Mon, 18 Mar 2024 15:28:26 +0000
Message-ID: <295927.c2004219540@nixpkgs.nixlore.dev>
In-Reply-To: <295927@nixpkgs.nixlore.dev>
References: <295927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295927#issuecomment-2004219540
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The compiled-in defaults are how systemd is compiled for this distribution. If you don't like the defaults, you're free to override the systemd package locally, but that's not something nixpkgs should have custom logic for.

If you don't want to have timesyncd running, disable it, rather than configuring an empty list of servers. https://github.com/NixOS/nixpkgs/pull/296924 further points out this behaviour in the documentation for this option.
