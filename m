From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: alsa-store.service crashes because `/var/lib/alsa/asound.state` does not exist
Date: Mon, 06 Jan 2025 22:40:39 +0000
Message-ID: <319809.c2574051886@nixpkgs.nixlore.dev>
In-Reply-To: <319809@nixpkgs.nixlore.dev>
References: <319809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319809#issuecomment-2574051886
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@comfysage
> when the service starts it's supposed to look for the file and source it. if it does not exist it should NOT error since the flag --ignore is given.

The --ignore flag is documented as "ignore 'No soundcards found' error". This is a different error to a missing `/var/lib/alsa/asound.state` file (which is the case when no store has yet been performed).

It looks like the proper solution here is to check that that file exists before running the restore command.
