From: "yomaq" <yomaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/healthchecks: add settingsFile option
Date: Sun, 26 May 2024 12:37:00 +0000
Message-ID: <314798.c2132205771@nixpkgs.nixlore.dev>
In-Reply-To: <314798@nixpkgs.nixlore.dev>
References: <314798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314798#issuecomment-2132205771
X-GitHub-Login: yomaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously the module would have you set an env variable that would point to a file for each secret you wanted to set, and the program would read the secret file rather than systemd.

Only one file is required. The `settingsFile` option added in this pr can handle all secret requirements, as it is using the systemd environmentFile directly.
But as to not to make any breaking changes I left the previous env variable options as is.
