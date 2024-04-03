From: "pagusupu" <pagusupu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: localsend-rs
Date: Wed, 03 Apr 2024 21:44:59 +0000
Message-ID: <300784.c2035655410@nixpkgs.nixlore.dev>
In-Reply-To: <300784@nixpkgs.nixlore.dev>
References: <300784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300784#issuecomment-2035655410
X-GitHub-Login: pagusupu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After testing with that derivation i was able to send files to my phone using the android localsend app fine and could find another device using localsend-rs but couldn't actually receive files. this is likely why you couldnt send files unless you didnt have the correct udp and tcp ports open (53317 by default). 

the send command wont let you specify where to send files until it finds another device which can receive it, then it lets you choose.

as far as i can tell the localsend gui app doesnt use `localsend` as a command but only works when executing a binary in the package unless im missing something. 

the repo is very recent so there are likely fixes needed, potentially with not being able to receive files unless its a nix specific issue which im unsure of, i think its fair to not have it packaged if thats not fixable but ill leave that up to you.
