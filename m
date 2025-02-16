From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Filebrowser service
Date: Sun, 16 Feb 2025 15:30:16 +0000
Message-ID: <306615.c2661484584@nixpkgs.nixlore.dev>
In-Reply-To: <306615@nixpkgs.nixlore.dev>
References: <306615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306615#issuecomment-2661484584
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for taking the time to set up this service! I'd like to see a module for this package included in NixOS. The configuration of this application is a bit complex. Some points that I gathered from looking at the docs:
- A basic `config.json` can be used to set a [number of options](https://filebrowser.org/cli/filebrowser). This should be relatively simple to generate from an nix attribute set.
- More complex configuration is available via the `filebrowser config` command. The config can be imported, however the config is not flat and the options in [`filebrowser config set`](https://filebrowser.org/cli/filebrowser-config-set) cannot be translated 1:1 to a json. If we want to allow for all these options I think it's necessary to generate all the relevant `filebrowser config set` commands from an attribute set.
- Users can be imported. Luckily in this case the json is flat and can contain all the options listed [in filebrowser users add](https://filebrowser.org/cli/filebrowser-users-add). We could use the `--overwrite` options of `filebrowser users import`. If the users is already created it will be updated, if not it will be created. The json can be easily generated from an attribute set, with the only remark that it should also include a unique ID. As the `--overwrite` options expect and ID and name.
- We could use the api in our tests to see if signing into an account works. The api is poorly documented, see https://github.com/filebrowser/docs/issues/1, but a simple login can be tested with `curl -Ss localhost:8001/api/login --data-raw '{"username":"admin","password":"admin"}'`.

I could try to implement some of the above points so that we can try to setup a way to configure filebrowser from this module. Any suggestions would be appreciated, as you have probably looked at the configurations possibilities for a lot longer than I did :).

Thanks!
