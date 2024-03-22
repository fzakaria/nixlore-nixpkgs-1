From: "tertsdiepraam" <tertsdiepraam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix run nixpkgs#kmail fails to launch -- The Email program encountered a fatal error and will terminate now. The error was: Unable to obtain agent type ''.
Date: Fri, 22 Mar 2024 08:58:35 +0000
Message-ID: <266565.c2014643972@nixpkgs.nixlore.dev>
In-Reply-To: <266565@nixpkgs.nixlore.dev>
References: <266565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266565#issuecomment-2014643972
X-GitHub-Login: tertsdiepraam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@k900 I've just run into this on `nixos-unstable` with plasma 6, so I think it's still an issue. If I just use the `kmail` package, it cannot find the account wizard, so I added `kmail-account-wizard`. Then it wants `akonadi` which I then added. And then it gets to this error.

The logs are the same for me as in the screenshot above but I'll post them as text:
```
org.kde.pim.akonadicore: Failed to request resource "" : "Cannot connect to the Akonadi service. (Unable to obtain agent type ''.)"
org.kde.pim.akonadicore: "Unable to obtain agent type ''."
org.kde.pim.akonadicore: Failed SpecialCollectionsRequestJob::slotResult "Cannot connect to the Akonadi service. (Unable to obtain agent type ''.)"
org.kde.pim.mailcommon: "The Email program encountered a fatal error and will terminate now.\nThe error was:\nUnable to obtain agent type ''."
```

So there's an additional issue with some dependencies that do not seem to be added automatically, which would also be a welcome improvement.

I'd love to help out, but I have no idea where to start. Let me know if there's anything I can do and thanks for all your amazing work on getting plasma to work on nixos :)

Edit: Here's some information that might or might not be useful: if I go through the email wizard, it says `akonadi_imap_resource is not available`. Maybe that's why it can't request that resource?
