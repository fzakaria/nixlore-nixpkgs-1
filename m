From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: NixOS
Date: Fri, 09 May 2025 21:05:24 +0000
Message-ID: <405651.c2867877598@nixpkgs.nixlore.dev>
In-Reply-To: <405651@nixpkgs.nixlore.dev>
References: <405651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405651#issuecomment-2867877598
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From `man 7 udev`:

> RULES FILES
> The udev rules are read from the files located in the system rules directories /usr/lib/udev/rules.d and /usr/local/lib/udev/rules.d, the volatile runtime directory /run/udev/rules.d and the local administration directory /etc/udev/rules.d. All rules files are collectively sorted and processed in lexical order, regardless of the directories in which they live. However, files with identical filenames replace each other. Files in /etc/ have the highest priority, files in /run/ take precedence over files with the same name under /usr/. This can be used to override a system-supplied rules file with a local file if needed; a symlink in /etc/ with the same name as a rules file in /usr/lib/, pointing to /dev/null, disables the rules file entirely. Rule files must have the extension .rules; other extensions are ignored.
> 
> Every line in the rules file contains at least one key-value pair. Except for empty lines or lines beginning with "#", which are ignored. There are two kinds of keys: match and assignment. If all match keys match against their values, the rule gets applied and the assignment keys get the specified values assigned.
> 
> A matching rule may rename a network interface, add symlinks pointing to the device node, or run a specified program as part of the event handling.
> 
> A rule consists of a comma-separated list of one or more key-operator-value expressions. Each expression has a distinct effect, depending on the key and operator used.


> I don't think you can split udev rules over multiple lines like this

In fact, that is what the check is complaining about. The lines with a trailing `,` don't actually *do* anything, because the action (`SYMLINK`) is not on that line. The reason it still *seemingly* works is `SYMLINK` just applying to everything - no real matching is being done, so that line just acts on everything. I am willing to bet you'd get the exact behavior as you got before if you comment out all the lines except the lines with `SYMLINK` and `NAME`.

And if that is the case, i'd say "working as intended": Flagging broken udev rules was exactly the reason for adding this.
