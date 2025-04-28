From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover.dev: 4.0.0.dev10 -> 4.0.0
Date: Mon, 28 Apr 2025 18:23:33 +0000
Message-ID: <303669.c2836114586@nixpkgs.nixlore.dev>
In-Reply-To: <303669@nixpkgs.nixlore.dev>
References: <303669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303669#issuecomment-2836114586
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FirelightFlagboy I have rebased it onto master (using the provided `./maintainers/scripts/auto-rebase/run.sh origin/nixpkgs-unstable` script) and squashed the commits, at https://github.com/KoviRobi/nixpkgs/tree/plover-update feel free to use that. I was unable to launch the QT GUI, I ran into
```
❯ ./result/bin/plover -g qt -l info
2025-04-28 19:22:25,922 [MainThread] INFO: Plover 4.0.0
2025-04-28 19:22:25,922 [MainThread] INFO: configuration directory: /home/rmk/.config/plover
2025-04-28 19:22:25,926 [MainThread] INFO: command: set_config (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,942 [MainThread] INFO: dictionary: json (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,944 [MainThread] INFO: dictionary: rtf (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,947 [MainThread] INFO: gui: none (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,964 [MainThread] INFO: machine: Gemini PR (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,966 [MainThread] INFO: machine: Keyboard (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,967 [MainThread] INFO: machine: Passport (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,968 [MainThread] INFO: machine: ProCAT (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,968 [MainThread] INFO: machine: Stentura (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,969 [MainThread] INFO: machine: TX Bolt (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,970 [MainThread] INFO: macro: repeat_last_stroke (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,971 [MainThread] INFO: macro: retro_delete_space (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,971 [MainThread] INFO: macro: retro_insert_space (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,972 [MainThread] INFO: macro: retro_toggle_asterisk (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,972 [MainThread] INFO: macro: retrospective_delete_space (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,973 [MainThread] INFO: macro: retrospective_insert_space (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,973 [MainThread] INFO: macro: retrospective_toggle_asterisk (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,974 [MainThread] INFO: macro: undo (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,975 [MainThread] INFO: meta: attach (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,976 [MainThread] INFO: meta: carry_capitalize (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,976 [MainThread] INFO: meta: case (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,977 [MainThread] INFO: meta: comma (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,977 [MainThread] INFO: meta: command (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,978 [MainThread] INFO: meta: glue (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,979 [MainThread] INFO: meta: if_next_matches (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,980 [MainThread] INFO: meta: key_combo (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,980 [MainThread] INFO: meta: mode (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,981 [MainThread] INFO: meta: retro_case (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,981 [MainThread] INFO: meta: retro_currency (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,982 [MainThread] INFO: meta: stop (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,982 [MainThread] INFO: meta: word_end (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
2025-04-28 19:22:25,983 [MainThread] INFO: system: English Stenotype (from plover 4.0.0 in /nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages)
Traceback (most recent call last):
  File "/nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/bin/.plover-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages/plover/scripts/main.py", line 76, in main
    gui = registry.get_plugin('gui', args.gui).obj
  File "/nix/store/bb6k4qc9k9l7hynj1zz57qkql2h3d0k6-python3.10-plover-4.0.0/lib/python3.10/site-packages/plover/registry.py", line 72, in get_plugin
    return self._plugins[plugin_type][plugin_name.lower()]
KeyError: 'qt'
```
it's only loading the `gui_none`, not sure if that is an error introduced in my rebase
