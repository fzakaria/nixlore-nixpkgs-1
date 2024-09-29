From: "MartiniMoe" <MartiniMoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nextcloud Memories App logging multiple errors and automatic indexing does not work
Date: Sun, 29 Sep 2024 10:33:52 +0000
Message-ID: <345267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345267
X-GitHub-Login: MartiniMoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In Nextclouds Log Viewer I can see multiple errors related to the Memories App:
```
[PHP] Error: Undefined array key 1 at /nix/store/dwsf1q72543bcv6qfswz47ax08b90fzj-nextcloud-app-memories-7.3.1/lib/Exif.php#440
	from ? by -- at 29.09.2024, 12:19:59
[PHP] Error: proc_open(): posix_spawn() failed: No such file or directory at /nix/store/dwsf1q72543bcv6qfswz47ax08b90fzj-nextcloud-app-memories-7.3.1/lib/Exif.php#435
	from ? by -- at 29.09.2024, 12:19:59
[core] Error: Error while running background job OCA\Memories\Cron\IndexJob (id: 20648, arguments: null)
	from ? by -- at 29.09.2024, 11:59:59
```
In Memories Admin Page I can see that the automatic indexing does not seem to work properly:
![image](https://github.com/user-attachments/assets/34c576b8-ec48-4df0-af0f-22f4c1df551d)
(The App is already installed on my instance for weeks)

### Steps To Reproduce
I installed Nextcloud and activated the Memories App like this:
```
  services.nextcloud = {
    enable = true;
    package = pkgs.nextcloud29;
    [...]
    extraApps = {
      inherit (config.services.nextcloud.package.packages.apps)
        [...]
        memories
      ;
    };
    extraAppsEnable = true;
```
### Expected behavior
I expect the automatic indexing to work properly and the Memories App to not fill my error logs.

### Notify maintainers
@Ma27 @onny @teto

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.4, NixOS, 24.05 (Uakari), 24.05.20240927.f651414`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/2vmkhm30kdnics1bnj9zgblh9yr4cpyw-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345267
