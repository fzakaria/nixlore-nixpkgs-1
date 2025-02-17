From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steel: init at 0.6.0-unstable-2025-02-27
Date: Mon, 17 Feb 2025 18:04:00 +0000
Message-ID: <380503.c2663812501@nixpkgs.nixlore.dev>
In-Reply-To: <380503@nixpkgs.nixlore.dev>
References: <380503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380503#issuecomment-2663812501
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> Unable to create repl history file "/home/mik/.steel/history"
> 
> [...]
> 
> Failed to save REPL history: No such file or directory (os error 2)
> ```
> 
> It does not work if `~/.steel` does not exist. (Seems to work when cloning the repo and running it with cargo)

I decided to remove the patch, as it would cause inconsistencies, specially in the future, as more thing could depend on `STEEL_HOME`. The history not being saved, can be easily fixed by setting STEEL_HOME manually (as it is not forced), to another value and then installing the library manually. I don't think there is any better solution than this, but I am open to ideas
