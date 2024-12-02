From: "hackerncoder" <hackerncoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/printing: set wantedBy to printer.target if startWhenNeeded
Date: Mon, 02 Dec 2024 14:48:39 +0000
Message-ID: <358452.c2511743820@nixpkgs.nixlore.dev>
In-Reply-To: <358452@nixpkgs.nixlore.dev>
References: <358452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358452#issuecomment-2511743820
X-GitHub-Login: hackerncoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out

>Note that for drop-in files, if one wants to remove entries from a setting that is parsed as a list (and is not a dependency), such as AssertPathExists= (or e.g.  ExecStart= in service units), one needs to first clear the list before re-adding all entries except the one that is to be removed. **Dependencies (After=, etc.) cannot be reset to an empty list, so dependencies can only be added in drop-ins**. If you want to remove dependencies, you have to override the entire unit.

https://man7.org/linux/man-pages/man5/systemd.unit.5.html

Setting WantedBy in the module is therefore meaningless, WantedBy is always [ multi-user.target printer.target ].
