From: "almino" <almino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud: Can't write to `config` or `apps` directory
Date: Fri, 02 May 2025 23:43:49 +0000
Message-ID: <403785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403785
X-GitHub-Login: almino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Nextcloud simply stopped working after a `sudo nixos-rebuild test --upgrade-all`.

I was testing some obscure integrations with Paperless and suddenly Nextcloud wouldn't work anymore.

I grabbed a new SSD, plugged it, installed a brand new version of NixOS, commented everything on my configuration.nix that wasn't required to make the system boot and still I can't make Nextcloud work.

I tried with and without `services.nextcloud.datadir` or `services.nextcloud.appstoreEnable`. I've been trying to get it back working since yesterday. I even tweaked the `config.php` file directly, without success.

I also tried `services.nextcloud.package = pkgs.nextcloud29`.

### Steps to reproduce

```nix
  services.nextcloud = {
    autoUpdateApps.enable = true;
    appstoreEnable = true;
    caching.redis = true;
    config = {
      adminpassFile = "/etc/${pass}";
      adminuser = "almino";
      dbtype = "pgsql";
      dbhost = "/var/run/postgresql";
    };
    configureRedis = true;
    enable = true;
    datadir = "/mnt/another-hdd/Nextcloud";
    hostName = hostName;
    https = true;
    # package = pkgs.nextcloud30;
    phpExtraExtensions = all: [ all.pdlib ];
    phpOptions = {
      memory_limit = lib.mkForce "10G";
      "opcache.revalidate_freq" = "60";
      "opcache.validate_timestamps" = "0";
      "opcache.save_comments" = "1";
      "opcache.jit" = "1255";
      "opcache.jit_buffer_size" = "8M";
      "opcache.interned_strings_buffer" = 20;
    };
    settings =
      let
        prot = "https"; # or http
      in
      {
        dbtype = "pgsql";
        dbhost = "/var/run/postgresql";
        default_phone_region = "BR";
        enabledPreviewProviders = [
          "OC\\Preview\\BMP"
          "OC\\Preview\\GIF"
          "OC\\Preview\\JPEG"
          "OC\\Preview\\Krita"
          "OC\\Preview\\MarkDown"
          "OC\\Preview\\Movie"
          "OC\\Preview\\MP3"
          "OC\\Preview\\OpenDocument"
          "OC\\Preview\\PNG"
          "OC\\Preview\\TXT"
          "OC\\Preview\\XBitmap"
          "OC\\Preview\\HEIC"
        ];
        mail_smtpmode = "sendmail";
        mail_sendmailmode = "pipe";
        maintenance_window_start = 1;
        # "memories.vod.ffmpeg" = "${ffmpeg}/bin/ffmpeg";
        # "memories.vod.ffprobe" = "${ffmpeg}/bin/ffprobe";
        overwriteprotocol = prot;
        overwritehost = hostName;
        "overwrite.cli.url" = "${prot}://${hostName}/";
        preview_ffmpeg_path = "${pkgs.ffmpeg-headless}/bin/ffmpeg";
        trusted_domains = [ localhost oldHostName ];
        trusted_proxies = import ../../net/cloudflare.ips.nix;
      };
  };
```

### Expected behaviour

Nextcloud should be fully functional

### Screenshots

![Image](https://github.com/user-attachments/assets/88b3259f-2e0a-4af8-9bf9-073098192510)

### Relevant log output

```console
reloading user units for gdm...
restarting sysinit-reactivation.target
reloading the following units: dbus.service, firewall.service
restarting the following units: polkit.service
starting the following units: accounts-daemon.service, systemd-sysctl.service, systemd-tmpfiles-resetup.service
the following new units were started: cloudflare.service, nextcloud-cron.timer, nextcloud-update-plugins.timer, phpfpm-nextcloud.service, phpfpm.target, postgresql.service, postgresqlBackup-nextcloud.timer, redis-nextcloud.service, system-phpfpm.slice, systemd-localed.service
warning: the following units failed: nextcloud-setup.service
× nextcloud-setup.service
     Loaded: loaded (/etc/systemd/system/nextcloud-setup.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Fri 2025-05-02 20:21:53 -03; 2s ago
 Invocation: 2edc731021cf45128e9d04bf55660865
    Process: 138236 ExecStart=/nix/store/g3sby441yff4gwdn0ijk3f471yl4aqzb-unit-script-nextcloud-setup-start/bin/nextcloud-setup-start (code=exited, status=1/FAILURE)
   Main PID: 138236 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
   Mem peak: 20.1M
        CPU: 128ms

mai 02 20:21:53 host nextcloud-setup-start[138248]: This can usually be fixed by giving the web server write access to the apps directory or disabling the App Store in the config file.
mai 02 20:21:53 host nextcloud-setup-start[138248]: An unhandled exception has been thrown:
mai 02 20:21:53 host nextcloud-setup-start[138248]: Exception: Environment not properly prepared. in /nix/store/dn7876i1shqfwdnbnkrqpxyw0i1a6qxg-nextcloud-30.0.10/lib/private/Console/Application.php:137
mai 02 20:21:53 host nextcloud-setup-start[138248]: Stack trace:
mai 02 20:21:53 host nextcloud-setup-start[138248]: #0 /nix/store/dn7876i1shqfwdnbnkrqpxyw0i1a6qxg-nextcloud-30.0.10/console.php(81): OC\Console\Application->loadCommands(Object(Symfony\Component\Console\Input\ArgvInput), Object(Symfony\Component\Console\Output\ConsoleOutput))
mai 02 20:21:53 host nextcloud-setup-start[138248]: #1 /nix/store/dn7876i1shqfwdnbnkrqpxyw0i1a6qxg-nextcloud-30.0.10/occ(33): require_once('/nix/store/dn78...')
mai 02 20:21:53 host nextcloud-setup-start[138248]: #2 {main}
mai 02 20:21:53 host systemd[1]: nextcloud-setup.service: Main process exited, code=exited, status=1/FAILURE
mai 02 20:21:53 host systemd[1]: nextcloud-setup.service: Failed with result 'exit-code'.
mai 02 20:21:53 host systemd[1]: Failed to start nextcloud-setup.service.
warning: error(s) occurred while switching to the new configuration
```

### Additional context

Outuput of the `nextcloud-occ --version` command:
```
Nextcloud is not installed - only a limited number of commands are available
Cannot write into "apps" directory.
This can usually be fixed by giving the web server write access to the apps directory or disabling the App Store in the config file.

An unhandled exception has been thrown:
Exception: Environment not properly prepared. in /nix/store/dn7876i1shqfwdnbnkrqpxyw0i1a6qxg-nextcloud-30.0.10/lib/private/Console/Application.php:137
Stack trace:
#0 /nix/store/dn7876i1shqfwdnbnkrqpxyw0i1a6qxg-nextcloud-30.0.10/console.php(81): OC\Console\Application->loadCommands(Object(Symfony\Component\Console\Input\ArgvInput), Object(Symfony\Component\Console\Output\ConsoleOutput))
#1 /nix/store/dn7876i1shqfwdnbnkrqpxyw0i1a6qxg-nextcloud-30.0.10/occ(33): require_once('/nix/store/dn78...')
#2 {main}
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.88, NixOS, 24.11 (Vicuna), 24.11.717586.3e362ce63e16`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@schneefux 
@bachp
@globin 
@Ma27 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/403785
