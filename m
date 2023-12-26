From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flutter: Add update script and fix version
Date: Tue, 26 Dec 2023 11:50:03 +0000
Message-ID: <276050.c1869485549@nixpkgs.nixlore.dev>
In-Reply-To: <276050@nixpkgs.nixlore.dev>
References: <276050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276050#issuecomment-1869485549
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you read the section in the nixpkgs manual and reviewed other scripts?

I couldn't find much info about update scripts and I missed the entry in the manual. I've read it now 

> An updateScript should determine what the latest version is, not expect the user to provide that information. As written there is no point in adding to passthru.updateScript since it will error without those arguments.

I made the script get the latest stable flutter version so there's now no need to provide any arguments for it to work.

> Scripts are generally written to be run from the root of nixpkgs, though ideally they should support being run from anywhere.

I also made the script automatically get the root of Nixpkgs, so it can now run anywhere as long as it's inside Nixpkgs.


Also, currently the script outputs the updated Nix code to the terminal so whoever updates Flutter can copy and paste it to Nixpkgs code. So since the script doesn't automatically update Nixpkgs code for now, should I keep the line `updateScript = ./update.py;`, anyway? Or should I remove it until it can?
