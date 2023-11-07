From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] slimserver: fix broken package
Date: Tue, 07 Nov 2023 10:20:04 +0000
Message-ID: <265556.c1798215912@nixpkgs.nixlore.dev>
In-Reply-To: <265556@nixpkgs.nixlore.dev>
References: <265556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265556#issuecomment-1798215912
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just have a small reservation that we might run into issues not encountered upstream.

I have this worry as well, which is why I was hesitant to go this route. I even wrote a parser to create overrides of all the packages in slimserver-vendor with their tarballs, but quickly ran into a different set of issues as those overrides didn't apply cleanly. Also, even with the downgrade to perl 5.36, upstream's pre-compiled modules aren't working on aarch64. I'm not sure there is any great solution here, outside upstream putting in the effort to migrate to CPAN modules.

I'm always happy to rethink this if we have problems, but did learn about the nixpkgs perl subsystem in the process here. :)

> I love the tests that you have added 👍

Using the JSON RPC we could in theory add more, and I'd love to if we can figure out what to add.
