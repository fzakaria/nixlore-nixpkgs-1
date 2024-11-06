From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: bruno-cli
Date: Wed, 06 Nov 2024 08:10:56 +0000
Message-ID: <335270.c2458956073@nixpkgs.nixlore.dev>
In-Reply-To: <335270@nixpkgs.nixlore.dev>
References: <335270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335270#issuecomment-2458956073
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try to do this in a few hours/days, thanks for bumping this!

Even if they are built from the same source, I think we should create a different derivation for it. I'm looking at the output of `bruno` and I all the files look related to the GUI application, so sharing those files with `bruno-cli` wouldn't help with disk space. Maybe with build time it would be more efficient, but I (and presumably most end users and some maintainers) am not familiar with making a package produce multiple outputs where the user can choose which outputs he wants. And merging `bruno` and `bruno-cli` into one package would cause other `bruno` users to download extra files which they'll probably never use.

I'd love to hear other maintainers' opinions on how we should split the GUI and the CLI app. cc @mattpolzin @lucasew @kashw2 @water-sucks @redyf
