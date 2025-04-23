From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud eager migrations break system rollback
Date: Wed, 23 Apr 2025 15:18:41 +0000
Message-ID: <333284.c2824666376@nixpkgs.nixlore.dev>
In-Reply-To: <333284@nixpkgs.nixlore.dev>
References: <333284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333284#issuecomment-2824666376
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is impossible to fix because running Nextcloud always requires the database schema to be up-to-date (so migrations must be executed on upgrade). Additionally it also checks the version in config.php and will refuse to run if the version from there is higher than the current version in the source code.
So the only way to rollback Nextcloud is to make a backup before and then upgrade it.
