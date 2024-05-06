From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostapd: add "wpa2" to authentication.mode enum
Date: Mon, 06 May 2024 22:29:12 +0000
Message-ID: <309028.c2097036429@nixpkgs.nixlore.dev>
In-Reply-To: <309028@nixpkgs.nixlore.dev>
References: <309028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309028#issuecomment-2097036429
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR doesn't change the default. It just adds a new value to the enum. I think the default should be kept as `wpa3-sae`.

I know, I was referring to the authentication modes as a sort of predefined defaults that users can choose from. Since this module uses settings-style options it doesn't need to be exhaustive, one can just add or override stuff if necessary.
 
> Supporting such devices (which aren't necessarily old, my printer is a 2021 model) is an important part of making hostapd work well for users out-the-box.

Yeah the device isn't old by itself, but it is probably running ancient software versions (better don't look :P)

> That said, it sounds like WPA-PSK-SHA256 is preferable, so we should be encouraging users to use that.

I agree, the SHA1 based method isn't insecure per-se, but it has been superseded by the sha256 one which is why I added only sha256 as an authentication mode to choose from.
 
> How about I rename "wpa2" to "wpa2-sha1", and document it as being less preferred than "wpa2-sha256"?

Sure that'd be good. Just FYI I'm not against adding this I just wasn't sure whether it would be worth the confusion since the the same can be achieved by setting one other option. But I guess it isn't bad for discoverability at least.

> Separately, we could consider changing `authentication.mode` to be a list of strings, rather than a string, to support multiple algorithms, as hostapd supports, and as openwrt configures.

The authentication modes do more than just defining the mgmt algorithms - they are used to determine which password options are necessary and some other related stuff. In hindsight the better thing would probably have been to split the modes just by their logical implications and allow multiple modes to be enabled (ie sae-based and wpa2-based) while allowing a separate option to set the mgmt modes to common tuples. But this would be a bigger (and breaking) change unfortunately.
