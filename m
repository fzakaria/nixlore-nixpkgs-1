From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nodejs_(14|16): drop
Date: Fri, 03 Nov 2023 12:32:55 +0000
Message-ID: <264358.c1792357568@nixpkgs.nixlore.dev>
In-Reply-To: <264358@nixpkgs.nixlore.dev>
References: <264358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264358#issuecomment-1792357568
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's a a little too early to remove nodejs 14 and 16. Sure, they are EOL but thanks to the intricacy of web frameworks, many web projects _still_ run on one of those.

Node.js 14 and 16 were planned to be removed last release, they were extended for this particular reason and we made an exception. It does not make sense to me to make two exceptions.

If you need those EOL versions for whatever reason, anyone is free to provide them via an out-of-tree repository, but, we have no resource to maintain those inside of nixpkgs.

> Also, openvscodeserver has been added in 23.05 and now it's being removed again in 23.11. Why is it straight up removed and not attempted to be updated? A lifetime of a single release is quite breaking.

Well, if people donate a package they do not maintain, the natural conclusion is that they will be removed as soon as we cannot find a way to make them work. Maintainers were pinged, nothing was done.

If you know how to update it, please update it, I tried to update it multiple times while waiting for upstream to make their move, I'm not maintainer of this package. It's not reasonable to expect the release management community to be de-facto maintainers of any abandoned package.

> As as side note, I think the users deserve to know how to acquire the old versions without having to read the source. Quite sure there will be _some_ users that depend on those versions, whether we like it or not.

For sure, but as said earlier, we have finite resources, if you would like to contribute in that area, please send pull requests to improve documentation on how to retrieve ancient versions of software.

Users will always depend on anything, it's not a reason to not perform the planned removals, otherwise we would be stuck with OpenSSL 0.x for those reasons. There's an equilibrium and a compromise, Node.js had this compromise for an entire release cycle. Now, it has to go.
