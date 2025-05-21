From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: tidy up the boot menu
Date: Wed, 21 May 2025 17:38:26 +0000
Message-ID: <406421.rc2100835094@nixpkgs.nixlore.dev>
In-Reply-To: <406421.patch.93b46ea3b33f@nixpkgs.nixlore.dev>
References: <406421@nixpkgs.nixlore.dev> <406421.patch.93b46ea3b33f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406421#discussion_r2100835094
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -173,9 +173,24 @@ def generate_config_entry(profile: str, gen: str) -> str:
> [...]
> +    depth = 2
> +    entry = ""
> +
> +    if len(specialisation_list) > 0:
> +        depth += 1
> +        entry += '/' * (depth-1)
> +
> +        if special:

```
restarting the following units: polkit.service
starting the following units: accounts-daemon.service
the following new units were started: NetworkManager-dispatcher.service, sysinit-reactivation.target, systemd-tmpfiles-resetup.service
> Adding configuration to bootloader
Traceback (most recent call last):
  File "/nix/store/jn4sc3jcn3112f02mfk1lfsbmyx821zb-limine-install.py", line 471, in <module>
    main()
  File "/nix/store/jn4sc3jcn3112f02mfk1lfsbmyx821zb-limine-install.py", line 332, in main
    config_file += generate_config_entry(profile, gen)
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/jn4sc3jcn3112f02mfk1lfsbmyx821zb-limine-install.py", line 184, in generate_config_entry
    if special:
       ^^^^^^^
NameError: name 'special' is not defined
Failed to install bootloader
```
Please do test it yourself before asking for a review, especially if you are working with a bootloader. One bad move and the system could become bricked.
