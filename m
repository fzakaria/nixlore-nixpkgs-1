From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] anki: add withAddons
Date: Sat, 24 May 2025 10:22:02 +0000
Message-ID: <404045.rc2105780204@nixpkgs.nixlore.dev>
In-Reply-To: <404045.patch.e9216c0d4cec@nixpkgs.nixlore.dev>
References: <404045@nixpkgs.nixlore.dev> <404045.patch.e9216c0d4cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404045#discussion_r2105780204
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/addons/default.nix b/pkgs/games/anki/addons/default.nix
> @@ -0,0 +1,186 @@
> [...]
> +      ln -s $PWD/user_files $temp/local-audio-yomichan
> +
> +      PYTHONPATH=$temp \
> +      WO_ANKI=1 \
> +      XDG_DATA_HOME=$temp \
> +      ${lib.getExe python3} -c \
> +        "from plugin import db_utils; \
> +         db_utils.init_db()"

Am I doing something wrong, here?

logs
```shellSession
$ nix-build -E 'with import ./. {}; anki.withAddons [ anki-addons.local-audio-yomichan ]'
/nix/store/m5xnw5676m4knf04gvw4iafv03cda2i7-anki-with-addons-24.11
$ ./result/bin/anki
Preparing to run...
2025-05-24 12:20:40,437:INFO:aqt.mediasrv: Serving on http://127.0.0.1:45005
Starting main loop...
Traceback (most recent call last):
  File "/nix/store/4wkpzs6jmszrz73pcplwn35bzyy2ml5s-anki-24.11/lib/python3.12/site-packages/aqt/progress.py", line 121, in handler
    func()
  File "/nix/store/4wkpzs6jmszrz73pcplwn35bzyy2ml5s-anki-24.11/lib/python3.12/site-packages/aqt/main.py", line 222, in on_window_init
    gui_hooks.main_window_did_init()
  File "/nix/store/4wkpzs6jmszrz73pcplwn35bzyy2ml5s-anki-24.11/lib/python3.12/site-packages/_aqt/hooks.py", line 2874, in __call__
    hook()
  File "/nix/store/0bd33lkc6q812wx7idhyrks9d23v748h-anki-addons/local-audio-yomichan/gui.py", line 30, in attempt_init_db_gui
    if not table_exists_and_has_data():
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0bd33lkc6q812wx7idhyrks9d23v748h-anki-addons/local-audio-yomichan/db_utils.py", line 123, in table_exists_and_has_data
    with sqlite3.connect(get_db_file()) as conn:
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
sqlite3.OperationalError: unable to open database file

2025-05-24 12:20:43,853:WARNING:waitress: unhandled close event
```
