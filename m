From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: add various has* flags useful for embedded systems
Date: Sat, 07 Dec 2024 18:43:44 +0000
Message-ID: <352629.c2525274345@nixpkgs.nixlore.dev>
In-Reply-To: <352629@nixpkgs.nixlore.dev>
References: <352629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352629#issuecomment-2525274345
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, yeah — maybe they should be properties of the platform that you can pass in when you instantiate Nixpkgs, like some of the other attributes here, and have a name that suggests it's a policy decision rather than a platform fact, like "enableLocalization" instead of "hasLocalization"?

Yes, I would be fine renaming all of them (except for maybe the stack unwinding options) to `enable*`.

> That makes sense, although here you're not checking libc. Maybe that would be better?

I don't think we have much infrastructure yet for configuring/querying facts about the libc. Even just using a different libc is non-trivial. (E.g. to use picolibc I have to set `libcCross` using an overlay, setting just the libc option in the platform is not enough if your libc is not in the list of predefined options.)

The ideal solution might be something like the linux configuration system we have so we can assert/query facts about the libc, but I feel like we are quite far away from that.
