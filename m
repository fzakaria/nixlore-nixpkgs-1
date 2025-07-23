From: "ashen-dawn" <ashen-dawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mediawiki: wfGetDB deprecated
Date: Wed, 23 Jul 2025 01:08:59 +0000
Message-ID: <336773.c3105292382@nixpkgs.nixlore.dev>
In-Reply-To: <336773@nixpkgs.nixlore.dev>
References: <336773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336773#issuecomment-3105292382
X-GitHub-Login: ashen-dawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay it looks like the change that will work is
```nix
echo "exit( \$this->getPrimaryDB()->tableExists( 'user' ) ? 1 : 0 );" | \
${php}/bin/php ${pkg}/share/mediawiki/maintenance/run.php eval --conf ${mediawikiConfig} && \
```

The `$this->getPrimaryDB()` is the current function that can be called from within maintenance scripts for this kind of thing, as`MediaWikiServices` wasn't in scope when I tried it (I think it needs dependency injection to have initialized, which doesn't happen for the maintenance shell / eval).  It appears that `$this` in that context is an instance of the [Maintenance](https://github.com/wikimedia/mediawiki/blob/e6f7acb10b82d2dded5743353e818d61c6203be5/maintenance/includes/Maintenance.php) class though so we can rely on anything that's there

We also should change the PHP file called from `eval.php` to `run.php eval`, as calling maintenance scripts directly was [deprecated in 1.40](https://www.mediawiki.org/wiki/Release_notes/1.40#Upgrading_notes_for_1.40)
> - Maintenance scripts should now be executed using maintenance/run.php, e.g. maintenance/run.php update not maintenance/update.php as before.

I'll put together a PR when I get a bit more time
