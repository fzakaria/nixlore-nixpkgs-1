From: "stuzenz" <stuzenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] keybase-gui: update to 6.2.4
Date: Fri, 05 Jan 2024 02:04:14 +0000
Message-ID: <278795.c1878010536@nixpkgs.nixlore.dev>
In-Reply-To: <278795@nixpkgs.nixlore.dev>
References: <278795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278795#issuecomment-1878010536
X-GitHub-Login: stuzenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, I had a PR updating `keybase-gui` here: #278346, did the hash value from there fail?
> 
> The actual fix for certificates happened with update to the (plain) `keybase` package here: #278033

From what I can read from your link, it is building 2 packages `kbfs` and `keybase` - the pull request I have done is for the client `keybase-gui` which has the issues noted for the certificates. As you might be aware, it has been an issue for all the clients from Android, MacOS, Windows ... and Linux. Now fixed upstream, but not reflected to the same version in our main trunk of the NixOS pkgs repo. We seem to be at version 6.2.2 when I look it up at nixos.org

I realise what I have written here conflicts with what you have noted, but anecdotally, I seemed to have issues until I did the overlay with what i have put in this pull request, once I rebuilt i got my message that all was good. From everything I have read it seems that the clients have the issue with the certs and anecdotally it seemed to play through with the changes in this pull request fixing things. It is quite likely your changes were also a dependency on this working.
