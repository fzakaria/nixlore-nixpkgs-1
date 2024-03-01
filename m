From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6 KMail fails to find akonadi_control
Date: Fri, 01 Mar 2024 07:31:57 +0000
Message-ID: <292450.c1972668477@nixpkgs.nixlore.dev>
In-Reply-To: <292450@nixpkgs.nixlore.dev>
References: <292450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292450#issuecomment-1972668477
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it, `~/.config/akonadi/akonadiserverrc` says
```ini
[%General]
Driver=QMYSQL
```
And deleting that file makes it launch at first, spam a ton of errors and then crash (same on subsequent launches). Looks like it did generate a new config that refers to QSQLITE instead, though.
