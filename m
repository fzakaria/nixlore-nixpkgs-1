From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomcat9: 9.0.95 -> 9.0.97
Date: Sun, 21 Jul 2024 15:22:37 +0000
Message-ID: <328932.c2241668732@nixpkgs.nixlore.dev>
In-Reply-To: <328932@nixpkgs.nixlore.dev>
References: <328932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328932#issuecomment-2241668732
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bug is present in pkgs/common-updater/generic-updater.nix (gitUpdater)
See https://github.com/NixOS/nixpkgs/blob/master/pkgs/common-updater/generic-updater.nix#L71

`patchlevel_unstable` argument parsing is broken, and is always true.
And in that case (when patchlevel_unstable is true/set), the patch version number cannot be greater or equal than 90.

That's explain why the target version in this PR is 9.0.89 (lower than actual) and why the [latest available version](https://tomcat.apache.org/tomcat-9.0-doc/changelog.html#Tomcat_9.0.91_(remm)) (9.0.91) has not been picked up by the script.
