From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: remove references also in CA-derivations
Date: Tue, 26 Nov 2024 10:01:02 +0000
Message-ID: <354451.c2500176083@nixpkgs.nixlore.dev>
In-Reply-To: <354451@nixpkgs.nixlore.dev>
References: <354451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354451#issuecomment-2500176083
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe this patch is incorrect; it would mean that the `disallowedReferences` check would _never_ trigger, even when we want it to. 

@emilazy I have found ~~65~~ 19 references in nixpkgs with ~~`rg "(disallowedReferences)|(remove-ereference-to)" --stats`~~ `rg --stats "disallowedReferences" $(rg "remove-references-to" -l)`  where `disallowedReferences` and `remove-ereferences-to` are used together. From a first glance it hasn't anything to do with CA-derivations but seems to be a common theme. But if I understood you correctly, they should _never_ be used together for the same references, right?

Take `gnuradio` for example https://github.com/NixOS/nixpkgs/blob/23e89b7da85c3640bbc2173fe04f4bd114342367/pkgs/applications/radio/gnuradio/shared.nix#L71-L75

and

https://github.com/NixOS/nixpkgs/blob/23e89b7da85c3640bbc2173fe04f4bd114342367/pkgs/applications/radio/gnuradio/shared.nix#L85-L93

So, what should we do about those?
