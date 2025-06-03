From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluemail: Redirect of OAuth flow fails
Date: Tue, 03 Jun 2025 09:26:50 +0000
Message-ID: <411000.c2934340334@nixpkgs.nixlore.dev>
In-Reply-To: <411000@nixpkgs.nixlore.dev>
References: <411000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411000#issuecomment-2934340334
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps it may be how I'm testing that is causing the problem? I removed the main package from my system to make sure clean, then built the version from the PR and running manually from the nix store. Maybe because its not installed properly it can't redirect back?

Yes, the protocol handler will only work if the package is installed through `environment.systemPackages`. (I noticed that the app registered another handler ("bluemail-notif"), added in the last force push. Not related to OAuth though.)
