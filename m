From: "ashen-dawn" <ashen-dawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mediawiki: wfGetDB deprecated
Date: Tue, 22 Jul 2025 23:03:00 +0000
Message-ID: <336773.c3105071970@nixpkgs.nixlore.dev>
In-Reply-To: <336773@nixpkgs.nixlore.dev>
References: <336773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336773#issuecomment-3105071970
X-GitHub-Login: ashen-dawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ever since the version bump in https://github.com/NixOS/nixpkgs/pull/424259, this has been preventing setup of new mediawiki databases, as the function has been entirely removed.  From <https://www.mediawiki.org/wiki/Release_notes/1.44>
> - wfGetDB(), deprecated in 1.39, has been removed.

This results in the `mediawiki-init` service moving on to calling the updater script without first calling the installer script, which then gives the following error (as it is being called on an empty database, and just checking for the existence of a table before continuing, see <https://github.com/wikimedia/mediawiki/blob/master/maintenance/update.php#L192>)
> Can not upgrade from versions older than 1.35, please upgrade to that version or later first.
