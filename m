From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/locale: Mention tzselect in docs and generated config
Date: Tue, 05 Dec 2023 14:29:37 +0000
Message-ID: <272271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272271
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

One of the easiest ways to select the timezone, `tzselect`, wasn't mentioned in the docs before:

```nix
$ tzselect
Please identify a location so that time zone rules can be set correctly.
Please select a continent, ocean, "coord", or "TZ".
 1) Africa
 2) Americas
 3) Antarctica
 4) Asia
 5) Atlantic Ocean
 6) Australia
 7) Europe
 8) Indian Ocean
 9) Pacific Ocean
10) coord - I want to use geographical coordinates.
11) TZ - I want to specify the timezone using the Posix TZ format.
#? 7
Please select a country whose clocks agree with yours.
 1) Åland Islands	 18) Greece		   35) Norway
 2) Albania		 19) Guernsey		   36) Poland
 3) Andorra		 20) Hungary		   37) Portugal
 4) Austria		 21) Ireland		   38) Romania
 5) Belarus		 22) Isle of Man	   39) Russia
 6) Belgium		 23) Italy		   40) San Marino
 7) Bosnia & Herzegovina  24) Jersey		   41) Serbia
 8) Britain (UK)	 25) Latvia		   42) Slovakia
 9) Bulgaria		 26) Liechtenstein	   43) Slovenia
10) Croatia		 27) Lithuania		   44) Spain
11) Czech Republic	 28) Luxembourg	   45) Svalbard & Jan Mayen
12) Denmark		 29) Malta		   46) Sweden
13) Estonia		 30) Moldova		   47) Switzerland
14) Finland		 31) Monaco		   48) Turkey
15) France		 32) Montenegro	   49) Ukraine
16) Germany		 33) Netherlands	   50) Vatican City
17) Gibraltar		 34) North Macedonia
#? 47

The following information has been given:

	Switzerland
	Büsingen

Therefore TZ='Europe/Zurich' will be used.
Selected time is now:	Tue Dec  5 15:24:52 CET 2023.
Universal Time is now:	Tue Dec  5 14:24:52 UTC 2023.
Is the above information OK?
1) Yes
2) No
#? 1

You can make this change permanent for yourself by appending the line
	TZ='Europe/Zurich'; export TZ
to the file '.profile' in your home directory; then log out and log in again.

Here is that TZ value again, this time on standard output so that you
can use the /run/current-system/sw/bin/tzselect command in shell scripts:
Europe/Zurich
```

It's not great how it says to set it in `.profile`, but the NixOS docs should be obvious that it should be set to `time.timeZone`.

## Things done

- [x] Ran `nix-build nixos/tests/installer.nix -A simple` successfully

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/272271
base-commit: 44a8d8f0450c47125db0d47e17ffdc8f8cc93834
