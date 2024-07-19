From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mangal: fix build; modernize
Date: Fri, 19 Jul 2024 10:31:17 +0000
Message-ID: <328284.c2238863923@nixpkgs.nixlore.dev>
In-Reply-To: <328284@nixpkgs.nixlore.dev>
References: <328284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328284#issuecomment-2238863923
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok for the updates to metadata and formatting. The build phase is ok as well, but since the code from the source is not changed this seems like a regression of either Nix or `buildGoModule`, as if the environment variable is not passed to the command. The `MANGAL_CONFIG_PATH` is supposed to tell mangal where to create the config file, with a fallback to `/homeless-shelter`. Still, creating and setting $HOME is a fine solution. This did work at least until nixpkgs commit `ab02aaff3517c7667aad7b72b1f7e126decbef12`.
