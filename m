From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pocket-id: init, pocket-id: init at 0.45.0
Date: Thu, 27 Mar 2025 05:55:46 +0000
Message-ID: <381867.c2756799739@nixpkgs.nixlore.dev>
In-Reply-To: <381867@nixpkgs.nixlore.dev>
References: <381867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381867#issuecomment-2756799739
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This issue was introduced in pocket-id/pocket-id@269b5a3 which added translations.

Translations use paraglide npm package that adds a build step in the vite config. When running `npx vite build` with internet, I assume it downloads the translations and populates src/sib/paraglide/messages with data inside js files. However when running it without internet, it fails silently (except in the last build step there are errors that the translation was not found in the paraglide folder, but paraglide itself doesn't say anything about the operation failing).

I'll investigate if there's some kind of offline mode for paraglide, I'm not sure why it needs to download translations, as it is present in the repo within json files. If it dosn't work, we could try to generate the js files from the json files, or somehow make a FOD that fetches the files.


The missing .svelte-kit/tsconfig.json warning can be fixed by `npx svelte-kit sync`, but doesn't help with our main issue.
