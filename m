From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruff: 0.1.7 -> 0.1.8, ruff-lsp: 0.0.45 -> 0.0.47
Date: Fri, 15 Dec 2023 16:35:14 +0000
Message-ID: <274092.c1858157156@nixpkgs.nixlore.dev>
In-Reply-To: <274092@nixpkgs.nixlore.dev>
References: <274092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274092#issuecomment-1858157156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is my understanding correct that the first nixpkgs-review had succeeded before the diffusers commit came in?

Both nixpkgs-review build all packages successful. 

> I.e. that there were no breakages after all and that it wasn't necessary to remove ruff from the check inputs?

It reduces the amount of rebuilds triggered and by that potential breakages when bumping linters. It is nice that people want to keep high quality code but if we update e.g. black and a new rule breaks many things that is just plain annoying and unnecessary. Hence if the linters are not touching our code, the rule of thumb is to always remove them to keep maintenance required lower.

> I'm also asking because I don't know why was ruff put there in the first place

It is listed in the projects requirements.txt as a dev input.
