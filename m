From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: 1.3.22 -> 1.4.1
Date: Sun, 24 Dec 2023 15:41:35 +0000
Message-ID: <273932.c1868544501@nixpkgs.nixlore.dev>
In-Reply-To: <273932@nixpkgs.nixlore.dev>
References: <273932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273932#issuecomment-1868544501
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I trace the version error all the way back through yargs, electron-builder, and electron and I'm 90% sure it is indirectly caused by https://github.com/electron/electron/issues/40501 (since yargs [expects](https://github.com/yargs/yargs/blob/e517318cea0087b813f5de414b3cdec7b70efe33/lib/yargs-factory.ts#L1617) [`require.main.filename`](https://github.com/yargs/yargs/blob/e517318cea0087b813f5de414b3cdec7b70efe33/lib/platform-shims/cjs.ts#L23) when loading via cjs)

As for what to do about it... I guess since I don't think we can make the `cwd` check work, to get it to work right with Electron 28, we can either get the teams-for-linux folks to move to ESM for loading or get them to add a `version` arg to the function and a `.version(version)` here:

https://github.com/IsmaelMartinez/teams-for-linux/blob/43ee13e8f3d741e03489de1c0726fe7691915373/app/config/index.js#L20

and propagate the `app.getVersion()` through here:

https://github.com/IsmaelMartinez/teams-for-linux/blob/43ee13e8f3d741e03489de1c0726fe7691915373/app/index.js#L15

and here:

https://github.com/IsmaelMartinez/teams-for-linux/blob/43ee13e8f3d741e03489de1c0726fe7691915373/app/appConfiguration/index.js#L14

Or something equivalent
