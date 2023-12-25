From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud28: ResourceLocator can not find a web root
Date: Mon, 25 Dec 2023 10:27:17 +0000
Message-ID: <275293.c1868914638@nixpkgs.nixlore.dev>
In-Reply-To: <275293@nixpkgs.nixlore.dev>
References: <275293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275293#issuecomment-1868914638
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so first of all, this doesn't seem to be an actual error. Exhibit A: the UI is still properly localized.

Now let me explain, why:

in https://github.com/nextcloud/server/blob/4bcaeb6/lib/private/Template/ResourceLocator.php#L47-L49 there's only one mapping from an absolute path to a webroot (the absolute path being the store-path of `pkgs.nextcloudXX`).
That means that when looking for stuff in `/var/lib/nextcloud/apps`, https://github.com/nextcloud/server/blob/4bcaeb6/lib/private/Template/ResourceLocator.php#L171-L180 will always be met because `findWebRoot` returns `null`.

Now, all of that still works because Nextcloud tries not only to retrieve a resource from `/var/lib/nextcloud`, but also from the actual serverroot (the store-path of `pkgs.nextcloudXX`) in a second attempt:

https://github.com/nextcloud/server/pull/40898/files#diff-e4e6e52eff461126ba40be8331fd739565e4325e80a6fcdd95f43c4fd8891681R68

And AFAIU this attempt will work because now it looks at the correct place for the translations of the files app.

I cannot reproduce broken translations for other apps as well.

So in my understanding, the issue here is that Nextcloud writes an error to the log even though the second attempt to locate the resource works fine (actually - one of the two attempts will always work for existing translations).

Do you want to file an upstream bug for that? IMHO that's the place where this should be fixed.
