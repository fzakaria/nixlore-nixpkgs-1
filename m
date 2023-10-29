From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set pname, version and name correctly in buildFHSEnvBubblewrap
Date: Sun, 29 Oct 2023 05:59:08 +0000
Message-ID: <262506.r1702897430@nixpkgs.nixlore.dev>
In-Reply-To: <262506@nixpkgs.nixlore.dev>
References: <262506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262506#pullrequestreview-1702897430
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really a fan of this double indirection; first building a combined name and then trying to parse the individual parts out again from a string.

`name` was more meant for things like Steam which don't really have a version. If you have pname + version, you should just use those directly.

I think the a better fix for this issue would be to adjust wrapType2 to take version + pname without name and stop passing custom combined names everywhere.
