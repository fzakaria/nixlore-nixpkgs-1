From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloudPackages: Include all apps
Date: Sun, 14 Sep 2025 16:53:52 +0000
Message-ID: <418955.c3289685195@nixpkgs.nixlore.dev>
In-Reply-To: <418955@nixpkgs.nixlore.dev>
References: <418955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418955#issuecomment-3289685195
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When adding the block list for broken apps, I'm also going to make the list of license overrides a nix expression instead of the json file we currently have. Then they can both be next to each other and it will be a bit simpler to handle IMO (and we can use lib.licenses.X instead of strings).

Sounds good to me :+1: 

> That's not feasible given the number of available apps. I would just rely on people reporting apps as broken. I know this is not the best practice, but I think in reality we can assume that 95%+ of apps will just work OOTB. There are not that many apps that do something that would not work on NixOS specifically.

I think there's a major difference between
* app is broken because of a poor implementation (this is the "not blessed" part, i.e. we provide what the marketplace does)
* app is broken because of "us", i.e. NixOS (e.g. because it's located in the store and downloads don't work or because the app's developers thought it's a nice idea to patch & re-include the config on the fly).

And I don't think it's a good end-result if people have to test-activate stuff to see whether or not it's broken. Which... brings me back to my original idea of working through it in batches with the open question being what to test. Possible criteria:

* scan the release tarball for ELFs (excl. node_modules if exists)
* skim over the apps we add in a batch (I think that helps by assessing if it needs further examination or not -- e.g. recognize vs. calendar)

On that note, another thing to watch out for are PHP extensions, though these are usually better documented.
