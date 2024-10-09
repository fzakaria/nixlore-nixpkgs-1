From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redmine: Allow importing repositories at startup
Date: Wed, 09 Oct 2024 23:02:47 +0000
Message-ID: <347302.c2403574351@nixpkgs.nixlore.dev>
In-Reply-To: <347302@nixpkgs.nixlore.dev>
References: <347302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347302#issuecomment-2403574351
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > it's recommended to enable this option only for the initial import and to disable it afterwards.
> 
> oof...

Yeah, that's because of the infinite timeout of the systemd unit. It shouldn't be configured to "infinity" forever. I agree it's a bit of a hack.

Hmm.. What I have just on my mind is a little script, that gets added to the path and basically does the same as the pre-start script. So we could just always install it and remove the option. That allows the user to start an import whenever they want and not just at startup. Though, I don't know if an important can be done that way while Redmine is running, but it's still a bit better I think.

What do you think?
