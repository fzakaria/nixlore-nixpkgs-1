From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] flutter: Construct SDK from Git repository + `flutter precache`
Date: Mon, 23 Oct 2023 12:21:54 +0000
Message-ID: <262789.c1775072686@nixpkgs.nixlore.dev>
In-Reply-To: <262789@nixpkgs.nixlore.dev>
References: <262789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262789#issuecomment-1775072686
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> re version: another solution to fix the version wouldbe to create a mock git binary that just echos a preset output based on the arguments
> 
> or is the .git needed after build aswell?

It is needed at runtime, as the Flutter CLI uses it for version info all the time. We could add it to the wrapper, though.

That would be quite an effort though. A wide range of Git commands would need to be mocked.
