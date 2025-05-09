From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: allow assigning other vsock number ranges
Date: Fri, 09 May 2025 15:18:05 +0000
Message-ID: <405508.c2866961564@nixpkgs.nixlore.dev>
In-Reply-To: <405508@nixpkgs.nixlore.dev>
References: <405508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405508#issuecomment-2866961564
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what do you think about setting an env variable that might be picked up by the test driver like it already does with network numbers?

Which numbers are you referring to? I thought the node indexes are derived from the order in the attribute-set (i.e. alphabetical ordering)? Am I missing something?

> this way we wouldnt implicitly encode the local index after the offset based on the order in the machines list...

I think it would be a little tedious to specify a vsock number for each machine, wouldn't it?
Or am I misunderstanding your idea?

My way of thinking is: this is a rather uncommon thing (though I got reminded that there's one case where this will be important - hence the PR), so let's provide a simple escape hatch here and do something with no additional configuration in the default case (i.e. if you're the only user, do `sshBackdoor.enable` and start debugging).
