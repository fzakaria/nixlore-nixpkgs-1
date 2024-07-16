From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lemmy-ui core dump on service start
Date: Tue, 16 Jul 2024 21:09:04 +0000
Message-ID: <327742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327742
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have lemmy running on a server (relevant configuration below):

```nix
{ pkgs, ...}:

{
  services.lemmy = {
    enable = true;
    nginx.enable = true;
    settings = {
      hostname = "lemmy.mariusdavid.fr";
    };
    database.createLocally = true;
    database.uri = "postgres:///lemmy?host=/run/postgresql&user=lemmy";
  };

  # ... SSL via nginx ...

  services.pict-rs.port = 5934;
}
``` 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install lemmy-ui on a server
2. Run it
3. Observe it perform a core-dump in systemd log with `journalctl -u lemmy -f`

(such as)
```
juil. 16 21:08:26 scrogne systemd[1]: lemmy-ui.service: Main process exited, code=dumped, status=4/ILL
juil. 16 21:08:26 scrogne systemd[1]: lemmy-ui.service: Failed with result 'core-dump'.
```

### Expected behavior
Lemmy-ui does not crash, and I can access the web interface via http (here via a reverse HTTPS nginx proxy)


### Additional context
lemmy-server, in rust, continue working, and I can access it via an app that does not use the web UI.

The core dump generated indicate this trace:

```
(gdb) bt
#0  0x00007f0e8a93333c in ?? ()
   from /nix/store/bdsv99pwm7ida3hnchhk533c0w5w4ffn-lemmy-ui-0.19.5/node_modules/.pnpm/@img+sharp-linux-x64@0.33.4/node_modules/@img/sharp-linux-x64/lib/../../sharp-libvips-linux-x64/lib/libvips-cpp.so.42
#1  0x69eb88400ae12900 in ?? ()
#2  0xc2a163c8ab82234a in ?? ()
#3  0x7ff8000000000000 in ?? ()
#4  0x000000000569ec00 in ?? ()
#5  0x00007f0e8b1392a4 in ?? ()
   from /nix/store/bdsv99pwm7ida3hnchhk533c0w5w4ffn-lemmy-ui-0.19.5/node_modules/.pnpm/@img+sharp-linux-x64@0.33.4/node_modules/@img/sharp-linux-x64/lib/../../sharp-libvips-linux-x64/lib/libvips-cpp.so.42
#6  0x00007ffde5af8a08 in ?? ()
#7  0x00007ffde5af8a20 in ?? ()
#8  0x00007f0e8b49bcd0 in ?? ()
   from /nix/store/bdsv99pwm7ida3hnchhk533c0w5w4ffn-lemmy-ui-0.19.5/node_modules/.pnpm/@img+sharp-linux-x64@0.33.4/node_modules/@img/sharp-linux-x64/lib/../../sharp-libvips-linux-x64/lib/libvips-cpp.so.42
#9  0x0000000000000000 in ?? ()
```

I took a look, and the file at `/nix/store/bdsv99pwm7ida3hnchhk533c0w5w4ffn-lemmy-ui-0.19.5/node_modules/.pnpm/@img+sharp-linux-x64@0.33.4/node_modules/@img/sharp-libvips-linux-x64/lib/libvips-cpp.so.42` have a different hash than the file of the same name in the input vips at `/nix/store/psydiwy0fxhiv00s2hbq40lkdn0nhicj-vips-8.15.2/lib/libvips-cpp.so.42`.

It happened on revision d4a44155a436c52c5554ec1df7965cf72c19ed4e

It also worked well in the past.

I’ll probably try working on it tomorrow, as it’s getting late, but I’m still making an issue, knowing my nasty habits to leaves things half finished and to not a PR. For now, I’m especially interested to know if that is a problem for someone else.

### Notify maintainers

@happysalada @billewanick @georgyo 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result. (ran on the server running lemmy, but I use flake and push from a PC)

```console
[user@scrogne:~]$ nix-shell -p nix-info --run "nix-info -m"
these 6 paths will be fetched (0.76 MiB download, 10.21 MiB unpacked):
  /nix/store/mhk0cm9nrjs855aq1vcivra9z9g9hn44-file-5.45
  /nix/store/5x2mvs15awr8jc1pl03cxr58c07h52dp-gnu-config-2024-01-01
  /nix/store/m9288777y854d5k0xkxgacc8rslrhb8r-gnumake-4.4.1
  /nix/store/yq6n8b0mnk0qxzbs3ajsjcp8ziwqylrl-patchelf-0.15.0
  /nix/store/5r0df66ikad3xw06azlqvswcvncll8wa-stdenv-linux
  /nix/store/iks1pihvbilsh5sy8qvpd638k422w9i8-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/5x2mvs15awr8jc1pl03cxr58c07h52dp-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/mhk0cm9nrjs855aq1vcivra9z9g9hn44-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/m9288777y854d5k0xkxgacc8rslrhb8r-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/yq6n8b0mnk0qxzbs3ajsjcp8ziwqylrl-patchelf-0.15.0' from 'https://cache.nixos.org'...
copying path '/nix/store/iks1pihvbilsh5sy8qvpd638k422w9i8-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/5r0df66ikad3xw06azlqvswcvncll8wa-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.37, NixOS, 24.11 (Vicuna), 24.11.20240716.d4a4415`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.16.1`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/store/3hl62p91s5kbn24r6yrsgv03ag252z2y-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327742
