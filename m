From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Mon, 16 Sep 2024 22:48:58 +0000
Message-ID: <336824.c2354163023@nixpkgs.nixlore.dev>
In-Reply-To: <336824@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#issuecomment-2354163023
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a little unsure whether this will make updating downstream packages like nexusmods-app easier or harder, since we'll have to ensure that Avalonia is updated and kept in sync too.

What I suggest for now, until we get a feel for it, is just remove the `avalonia` dependency from `buildInputs` as soon as it doesn't satisfy the requirements of the dependent package.  That'll probably happen with your next `nexusmods-app` upgrade.  Then your `fetch-deps` will pull in the binary package again.

What I'll probably do next is upgrade avalonia to latest (11.1.x) and test it with more packages in nixpkgs to see how smoothly they upgrade.
