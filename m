From: "Garmelon" <Garmelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mediawiki-init service fails when using sqlite
Date: Sat, 11 Nov 2023 01:57:24 +0000
Message-ID: <266761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266761
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using `services.mediawiki` with `database.type = "sqlite";`, `mediawiki-init.service` fails to run without errors. This results in the freshly created mediawiki instance not working.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure a basic mediawiki instance on a fresh system: https://github.com/NixOS/nixpkgs/blob/9dd6d8cffc08264094faf538bfb61f24652242ec/nixos/tests/mediawiki.nix#L9-L12
2. Set `services.mediawiki.database.type = "sqlite";`
3. Switch to the config and observe log messages similar to this:
```
Nov 11 01:32:20 mediawiki mediawiki-init-start[410]: PHP 8.1.24 is installed.
Nov 11 01:32:20 mediawiki mediawiki-init-start[410]: Warning: Could not find APCu or WinCache. Object caching is not enabled.
Nov 11 01:32:20 mediawiki mediawiki-init-start[410]: GNU diff3 text comparison utility not found. You can ignore this for now, but might run into edit conflicts more frequently.
Nov 11 01:32:20 mediawiki mediawiki-init-start[410]: Found GD graphics library built-in. Image thumbnailing will be enabled if you enable uploads.
Nov 11 01:32:20 mediawiki mediawiki-init-start[410]: Git version control software not found. You can ignore this for now. Note Special:Version will not display commit hashes.
Nov 11 01:32:20 mediawiki mediawiki-init-start[410]: Using server name "http://localhost".
Nov 11 01:32:20 mediawiki mediawiki-init-start[410]: Using server URL "http://localhost/".
Nov 11 01:32:20 mediawiki mediawiki-init-start[410]: Warning: Your default directory for uploads (/nix/store/r1pr2hyap3hna83p9laiw2pqjvc6b2ab-mediawiki-full-1.39.4/share/mediawiki/images/) is not checked for vulnerability to arbitrary script execution during the CLI install.
Nov 11 01:32:20 mediawiki mediawiki-init-start[410]: Using the PHP intl extension for Unicode normalization.
Nov 11 01:32:20 mediawiki mediawiki-init-start[410]: The environment has been checked. You can install MediaWiki.
Nov 11 01:32:20 mediawiki mediawiki-init-start[410]: Setting up database
Nov 11 01:32:20 mediawiki mediawiki-init-start[410]: Cannot create the data directory /nix/store/r1pr2hyap3hna83p9laiw2pqjvc6b2ab-mediawiki-full-1.39.4/share/mediawiki/data, because the parent directory /nix/store/r1pr2hyap3hna83p9laiw2pqjvc6b2ab-mediawiki-full-1.39.4/share/mediawiki is not writable by the webserver. The installer has determined the user your webserver is running as. Make the data directory writable by it to continue. On a Unix/Linux system do: cd /nix/store/r1pr2hyap3hna83p9laiw2pqjvc6b2ab-mediawiki-full-1.39.4/share/mediawiki mkdir data chgrp wwwrun data chmod g+w data
Nov 11 01:32:20 mediawiki mediawiki-init-start[410]: done
Nov 11 01:32:20 mediawiki mediawiki-init-start[410]: Cannot create the data directory /nix/store/r1pr2hyap3hna83p9laiw2pqjvc6b2ab-mediawiki-full-1.39.4/share/mediawiki/data, because the parent directory /nix/store/r1pr2hyap3hna83p9laiw2pqjvc6b2ab-mediawiki-full-1.39.4/share/mediawiki is not writable by the webserver. The installer has determined the user your webserver is running as. Make the data directory writable by it to continue. On a Unix/Linux system do: cd /nix/store/r1pr2hyap3hna83p9laiw2pqjvc6b2ab-mediawiki-full-1.39.4/share/mediawiki mkdir data chgrp wwwrun data chmod g+w data
Nov 11 01:32:20 mediawiki systemd[1]: mediawiki-init.service: Main process exited, code=exited, status=1/FAILURE
Nov 11 01:32:20 mediawiki systemd[1]: mediawiki-init.service: Failed with result 'exit-code'.
Nov 11 01:32:20 mediawiki systemd[1]: Failed to start mediawiki-init.service.
```
4. Set `services.mediawiki.extraConfig = "$wgShowExceptionDetails = true;";`
5. Visit the mediawiki instance and observe
```
MediaWiki internal error.

Original exception: [963631124cba13538768a188] /index.php?title=Main_Page Wikimedia\Rdbms\DBQueryError: A database query error has occurred. Did you forget to run your application's database schema updater after upgrading or after adding a new extension?

Please see https://www.mediawiki.org/wiki/Special:MyLanguage/Manual:Upgrading and https://www.mediawiki.org/wiki/Special:MyLanguage/Manual:How_to_debug for more information.

Error 1: no such table: page
Function: WikiPage::pageData
Query: SELECT page_id,page_namespace,page_title,page_is_redirect,page_is_new,page_random,page_touched,page_links_updated,page_latest,page_len,page_content_model FROM "page" WHERE page_namespace = 0 AND page_title = 'Main_Page' LIMIT 1

[backtrace omitted]
```

### Expected behavior
`mediawiki-init.service` runs without errors and the resulting mediawiki instance is usable.

### Additional context
From what I can tell, `mediawiki-ini.service` calls `install.php` without the `--dbpath` option. As [documented here](https://www.mediawiki.org/wiki/Manual:Install.php), this option specifies the path for the SQLite DB, which defaults to `$IP/data`. Since that default directory is in the store and not writable, `install.php` then crashes. This means that the database is not created and no migrations are applied, hence the mediawiki instance does not work.

A possible solution would be to add a `database.path` option to the `services.mediawiki` module that
1. is passed with `--dbpath` to `install.php`
2. sets the `$wgSQLiteDataDir` option in `LocalSettings.php`

### Notify maintainers
@Mic92 (from commit history)

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.58, NixOS, 23.05 (Stoat), 23.05.20231018.80c1aab`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266761
