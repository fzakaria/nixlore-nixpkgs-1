From: "NiklasVousten" <NiklasVousten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding crab hole
Date: Mon, 16 Sep 2024 15:01:40 +0000
Message-ID: <341598.c2353177964@nixpkgs.nixlore.dev>
In-Reply-To: <341598@nixpkgs.nixlore.dev>
References: <341598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341598#issuecomment-2353177964
X-GitHub-Login: NiklasVousten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Thank you for your Feedback. This was very helpful!**
I got inspired by some different existing configs, which then may have resulted in a bit of strange code. But your suggestions helped to clean this up a lot.

*About some of the suggestions:*

In my understanding, the following line ensures, that the service can only get the specified capabilities. This would improve security. So I think it is sensible to keep this line.
`CapabilityBoundingSet = "CAP_NET_BIND_SERVICE";`

Now on the prestart block.
The issue I had, where null values. For example, some values are not needed for the downstream, depending on the protocol. So `udp` will not need `certificate`. Thus I set the default to `null`, which then will be left out by the prestart block.

It can be solved with an apply for the downstream options, similar to the prestart.
One Issue i notices then, is missing required options like `certificate` for the `quick` protocol. It will fail at the build step and not on the validation.

Do you have a solution in mind for this case? Or can nudge me to a helpful resource?
I have tried enums once, but this failed (maybe I did not do it correctly).
