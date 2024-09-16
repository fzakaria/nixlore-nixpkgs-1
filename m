From: "Caesarovich" <Caesarovich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq outputs error everytime the graph content is edited
Date: Mon, 16 Sep 2024 19:17:47 +0000
Message-ID: <341683.c2353724190@nixpkgs.nixlore.dev>
In-Reply-To: <341683@nixpkgs.nixlore.dev>
References: <341683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341683#issuecomment-2353724190
X-GitHub-Login: Caesarovich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, this bug is due to a mismatch between the Node version and the better_sqlite3 binary:

```
21:16:07.938 › Error: The module '/nix/store/52jpm7v5fclyj1bxhjhsh016acp0w47n-logseq-0.10.9/share/logseq/resources/app/node_modules/better-sqlite3/build/Release/better_sqlite3.node'
was compiled against a different Node.js version using
NODE_MODULE_VERSION 118. This version of Node.js requires
NODE_MODULE_VERSION 125. Please try re-compiling or re-installing
the module (for instance, using `npm rebuild` or `npm install`).: logseq_local_/home/cesar/Desktop/test
```

My guess is that we should either downgrade the Node/Electron version or run `npm install` post-install.
