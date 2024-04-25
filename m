From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to run container jobs using `services.github-runners`
Date: Thu, 25 Apr 2024 10:01:56 +0000
Message-ID: <306373.c2076818907@nixpkgs.nixlore.dev>
In-Reply-To: <306373@nixpkgs.nixlore.dev>
References: <306373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306373#issuecomment-2076818907
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thomasjm , you're absolutely right. Mounting `/nix` in the container does seem to solve the issue.
Now I'm wondering how we could fix this without having to change the workflow itself (since it could cause compatibility issues when using the workflow on non-NixOS runners).

I think the issue stems from the dynamic library loader, having a hard-coded path to the loader in the Nix store.
