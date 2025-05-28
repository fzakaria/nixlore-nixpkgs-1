From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: Switch to projectignis for card image downloads
Date: Wed, 28 May 2025 20:05:49 +0000
Message-ID: <411814.c2917478722@nixpkgs.nixlore.dev>
In-Reply-To: <411814@nixpkgs.nixlore.dev>
References: <411814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411814#issuecomment-2917478722
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The context that you are missing from that discussion is someone was using a curl script to request every card at once.

I got a links to messages on the ygoprodeck discord (I *really* wish that damn platform wasn't the standard for this kind of communication, I miss freely linkable forums that didn't mandate sign-up…) where:

1. A github project was linked that downloaded all of ygoprodeck's card images for edopro, with the reaction "Good lord... thank you for bringing this to my attention" from the owner.
   https://discord.com/channels/248740693537718272/248743630649556992/951575964075311154
2. A discussion was shown with a disgruntled EDOPro user who, after the project from point 1 was taken down, overrode the card URL to the ygoprodeck one.
   They were told that, in an issue on the now-deleted repository (sadly not on archive.org…), the owner explicitly stated that he does not condone the usage of the images for simulators.
   And an admin of the EDOPro discord stepped in and explained that, if the ygoprodeck owner doesn't condone this usage, then neither do they.
   https://discord.com/channels/248740693537718272/248743630649556992/953320944934481931

> the most requests that could be sent is if someone opens the deck builder for the first time and tries to load all the cards. This conforms to the wishes of ygopro

Well, clearly this *doesn't* conform to the wishes, because there is no rate limiting in EDOPro to actually ensure that this spam doesn't happen. We have a warning in the package about this… that most users, realistically, are not gonna see and heed. At most, we could say "well, we put the warning *somewhere*, so, really, it's the user's fault for ignoring it"? That's silly.

> The cards edopro hosts are low-res […], if this was merged the quality of the application will be lowered.

Honestly? I couldn't care less about the picture quality. The actual text box below the card is there for readability, the card image is more or less just a visual aid. At least for the way I play these games.

And if you *really* desire higher quality images, you are still able to:

1. Find an externally hosted download of an archive with ygoprodeck's images and unpack the images into your pics folder, to spare their hosting resources.
2. Override the package and do exactly what has been deemed "not condoned", at your own risk.

…which is exactly how EDOPro releases themselves handle this.

> and outdated

`pics.projectignis.org` has images for prerelease cards, `images.ygoprodeck.com` does not. This conversation started (for me at least) because someone on the EDOPro discord (maybe you could join again to look at the conversation?) complained about prerelease cards lacking card images, which was debugged to us not using their image URL.
