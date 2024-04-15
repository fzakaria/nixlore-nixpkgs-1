From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bump elm node packages
Date: Mon, 15 Apr 2024 12:11:48 +0000
Message-ID: <304198.c2056688307@nixpkgs.nixlore.dev>
In-Reply-To: <304198@nixpkgs.nixlore.dev>
References: <304198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304198#issuecomment-2056688307
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did not try to investigate it but my first guess from:

```
       > npm ERR! [esbuild] Trying to download "https://registry.npmjs.org/@esbuild/linux-x64/-/linux-x64-0.20.2.tgz"
       > npm ERR! [esbuild] Failed to download "https://registry.npmjs.org/@esbuild/linux-x64/-/linux-x64-0.20.2.tgz": getaddrinfo EAI_AGAIN registry.npmjs.org
```

is that npm install (or post-install or so) tries to download the tgz from the internet which fails in the sandbox. I'm not sure why it needs to download it or what initiates that download. Maybe it could avoided. If not I think we can try to fetch this using nix and put them into the node_modules in patchPhase which might be enough for npm to skip trying to fetch these cowboy-style. Likely these are invisible to node2nix since npm allows any sort of user defined effect in the install phase.
