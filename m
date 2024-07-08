From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: auto-cpufreq has runtime error.
Date: Mon, 08 Jul 2024 16:52:44 +0000
Message-ID: <325514.c2214687326@nixpkgs.nixlore.dev>
In-Reply-To: <325514@nixpkgs.nixlore.dev>
References: <325514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325514#issuecomment-2214687326
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing #325571 upon digging into this deeper: it looks like this error is due to the removal of asyncore from python 3.12 which is effecting pyinotify. See: https://github.com/seb-m/pyinotify/issues/204 and https://peps.python.org/pep-0594/

This probably means anything running on python 3.12 with pyinotify is also broken. Ill make the fix there.
