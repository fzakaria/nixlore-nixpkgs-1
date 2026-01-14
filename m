From: "HeartBurzum" <HeartBurzum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: stuck in "Preparing Preview" when opening the print dialog
Date: Wed, 14 Jan 2026 01:54:32 +0000
Message-ID: <272907.c3747330729@nixpkgs.nixlore.dev>
In-Reply-To: <272907@nixpkgs.nixlore.dev>
References: <272907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272907#issuecomment-3747330729
X-GitHub-Login: HeartBurzum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For my system, I narrowed this down to a problem where Firefox hangs when trying to talk with cups. The moment I stopped cups (`sudo systemctl stop cups` and `sudo systemctl stop cups.socket`), Firefox was freed from whatever deadlock it was in, and my print dialog and PDF downloads immediately came back. I ended up stopping cups, deleting `/var/lib/cups` and `/var/spool/cups`, and starting cups again, which fixed the problem for me. Maybe some state files that cups stores were corrupted or otherwise problematic?

This solution worked for me, i moved both folders, but it looks like in the end I was able to move `/var/lib/cups` back and only `/var/spool/cups` was the issue after restarting the service it stopped hanging and was able to print.
