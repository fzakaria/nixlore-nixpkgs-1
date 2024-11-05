From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libamplsolver: mark cross-compile as broken
Date: Tue, 05 Nov 2024 17:03:33 +0000
Message-ID: <353865.c2457720804@nixpkgs.nixlore.dev>
In-Reply-To: <353865@nixpkgs.nixlore.dev>
References: <353865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353865#issuecomment-2457720804
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think so. Here is an excerpt from the build script:
```c
	if (sizeof(double) == 2*sizeof(long))
		a = Lcheck();
	else if (sizeof(double) == 2*sizeof(int)) {
		Ldef = 1;
		a = icheck();
		}
	else if (sizeof(double) == sizeof(long))
```
These might be wrong if we just run it on the builder.
