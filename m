From: "Smona" <Smona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] beatsabermodmanager: add desktop files
Date: Fri, 04 Oct 2024 03:22:06 +0000
Message-ID: <345883.c2392718449@nixpkgs.nixlore.dev>
In-Reply-To: <345883@nixpkgs.nixlore.dev>
References: <345883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345883#issuecomment-2392718449
X-GitHub-Login: Smona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested a little more carefully, and found that if the options to enable OneClick installs are clicked in the app, generating the desktop file for that scheme handler in `~/.local/share/applications`, it re-breaks OneClick installs. Not sure what's going on there, maybe that desktop file shadows the one installed by the package, but MimeType handlers are still disabled from there?

Either way, this is fixed in the latest commit by using a different name for the desktop files in the output.
