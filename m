From: "wskeele" <wskeele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: duplicity: "--include-filelist" option cannot be used with current module
Date: Sun, 30 Jun 2024 16:42:35 +0000
Message-ID: <323622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323622
X-GitHub-Login: wskeele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Duplicity has an "--include-filelist" option, which cannot currently be used with the current duplicity nixos module.

Attempting to use the "extraFlags" option in duplicity results in a runtime error:

e.g:
```
services.duplicity.enable = true;
services.duplicity.extraFlags = [ "--include-filelist" "/path/to/filelist.txt" ];
```
In journalctl:
```
duplicity-start[1412601]: + /nix/store/hdba3228kxmkd24nsi1mww3hnnrzpwz1-duplicity-2.2.3/bin/duplicity cleanup scp://<omitted> --force --archive-dir /var/lib/duplicity --include-filelist /nix/store/gc0wm40y2hh7nvxy7k>
duplicity-start[1412608]: CommandLineError: Option '--include-filelist' is not a valid option for command 'cleanup'.
duplicity-start[1412608]: Options valid for command 'cleanup' are:
duplicity-start[1412608]: --archive-dir --azure-blob-tier --azure-max-block-size
duplicity-start[1412608]: --azure-max-connections --azure-max-single-put-size --b2-hide-files
duplicity-start[1412608]: --backend-retry-delay --cf-backend --compare-data --config-dir
duplicity-start[1412608]: --copy-blocksize --copy-links --current-time --encrypt-key
duplicity-start[1412608]: --encrypt-secret-keyring --encrypt-sign-key --fail-on-volume
duplicity-start[1412608]: --file-changed --file-prefix --file-prefix-archive
duplicity-start[1412608]: --file-prefix-jsonstat --file-prefix-manifest --file-prefix-signature
duplicity-start[1412608]: --force --ftp-passive --ftp-regular --full-if-older-than --gpg-binary
duplicity-start[1412608]: --gpg-options --hidden-encrypt-key --idr-fakeroot --ignore-errors
duplicity-start[1412608]: --imap-full-address --imap-mailbox --jsonstat --log-fd --log-file
duplicity-start[1412608]: --log-timestamp --max-blocksize --metadata-sync-mode --mf-purge
duplicity-start[1412608]: --mp-segment-size --name --no-compression --no-encryption
duplicity-start[1412608]: --no-files-changed --no-print-statistics --no-restore-ownership
duplicity-start[1412608]: --null-separator --num-retries --numeric-owner --par2-options
duplicity-start[1412608]: --par2-redundancy --par2-volumes --path-to-restore --progress
duplicity-start[1412608]: --progress-rate --pydevd --rename --restore-time --rsync-options
duplicity-start[1412608]: --s3-endpoint-url --s3-kms-grant --s3-kms-key-id
duplicity-start[1412608]: --s3-multipart-chunk-size --s3-multipart-max-procs --s3-region-name
duplicity-start[1412608]: --s3-unencrypted-connection --s3-use-deep-archive --s3-use-glacier
duplicity-start[1412608]: --s3-use-glacier-ir --s3-use-ia --s3-use-onezone-ia --s3-use-rrs
duplicity-start[1412608]: --s3-use-server-side-encryption --s3-use-server-side-kms-encryption
duplicity-start[1412608]: --scp-command --sftp-command --show-changes-in-set --sign-key
duplicity-start[1412608]: --skip-if-no-change --skip-volume --ssh-askpass --ssh-options
duplicity-start[1412608]: --ssl-cacert-file --ssl-cacert-path --ssl-no-check-certificate
duplicity-start[1412608]: --swift-storage-policy --tempdir --time-separator --timeout
duplicity-start[1412608]: --use-agent --verbosity --version --webdav-headers
duplicity-start[1412608]: See man page for more information.
duplicity-start[1412608]: Enter 'duplicity --help' for help screen
```
The module generates a script which contains both the "cleanup" and regular backup command:
```nix
        script =
          let
            target = escapeShellArg cfg.targetUrl;
            extra = escapeShellArgs ([ "--archive-dir" stateDirectory ] ++ cfg.extraFlags);
            dup = "${pkgs.duplicity}/bin/duplicity";
          in
          ''
            set -x
            ${dup} cleanup ${target} --force ${extra}
            ${lib.optionalString (cfg.cleanup.maxAge != null) "${dup} remove-older-than ${lib.escapeShellArg cfg.cleanup.maxAge} ${target} --force ${extra}"}
            ${lib.optionalString (cfg.cleanup.maxFull != null) "${dup} remove-all-but-n-full ${toString cfg.cleanup.maxFull} ${target} --force ${extra}"}
            ${lib.optionalString (cfg.cleanup.maxIncr != null) "${dup} remove-all-inc-of-but-n-full ${toString cfg.cleanup.maxIncr} ${target} --force ${extra}"}
            exec ${dup} ${if cfg.fullIfOlderThan == "always" then "full" else "incr"} ${lib.escapeShellArgs (
              [ cfg.root cfg.targetUrl ]
              ++ concatMap (p: [ "--include" p ]) cfg.include
              ++ concatMap (p: [ "--exclude" p ]) cfg.exclude
              ++ (lib.optionals (cfg.fullIfOlderThan != "never" && cfg.fullIfOlderThan != "always") [ "--full-if-older-than" cfg.fullIfOlderThan ])
              )} ${extra}
          '';
```
However, the "cleanup" command does not make sense with "include-filelist".

See also: https://github.com/fort-nix/nix-bitcoin/issues/710 and https://github.com/fort-nix/nix-bitcoin/blob/master/modules/backups.nix

### Notify maintainers
@corngood

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.33, NixOS, 24.11 (Vicuna), 24.11.20240616.b60ebf5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/5w7nhyvrgsa81h0kyifmbl6j97hvlzh5-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323622
