From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] anki: add withAddons
Date: Sat, 24 May 2025 10:25:00 +0000
Message-ID: <404045.rc2105780818@nixpkgs.nixlore.dev>
In-Reply-To: <404045.patch.a6826b410364@nixpkgs.nixlore.dev>
References: <404045@nixpkgs.nixlore.dev> <404045.patch.a6826b410364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404045#discussion_r2105780818
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/addons/anki-utils.nix b/pkgs/games/anki/addons/anki-utils.nix
> @@ -0,0 +1,126 @@
> [...]
> +        dontStrip ? true,
> +        nativeBuildInputs ? [ ],
> +        passthru ? { },
> +        meta ? { },
> +        # Script run after "user_files" folder is populated.
> +        # Used when an add-on needs to process and change "user_files" based
> +        # on what the user added to it.
> +        processUserFiles ? "",

I'm trying to package [ankimon](https://github.com/eljamm/nixpkgs/commit/1c6abad85753c98e72b528d0a7b51a5716f48e06), but the addon wants to write to some files:

logs
```shellSession
$ nix-build -E 'with import ./. {}; anki.withAddons [ anki-addons.ankimon ]'
/nix/store/py3wd86xba2zlzlvms238qhvx449qfcr-anki-with-addons-24.11
$ ./result/bin/anki
Preparing to run...
2025-05-24 12:14:54,216:INFO:aqt.mediasrv: Serving on http://127.0.0.1:40971
Qt warning: Couldn't load pipewire-0.3 library
Qt warning: Couldn't resolve pipewire-0.3 symbols
Traceback (most recent call last):
  File "/nix/store/4wkpzs6jmszrz73pcplwn35bzyy2ml5s-anki-24.11/lib/python3.12/site-packages/aqt/addons.py", line 250, in loadAddons
    __import__(addon.dir_name)
  File "/nix/store/crf671p58f4ssicdbpzkfrx2yl9sn420-anki-addons/ankimon/__init__.py", line 392, in <module>
    write_local_file(local_file_path, github_content)
  File "/nix/store/crf671p58f4ssicdbpzkfrx2yl9sn420-anki-addons/ankimon/__init__.py", line 341, in write_local_file
    with open(file_path, 'w', encoding='utf-8') as file:
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
OSError: [Errno 30] Read-only file system: '/nix/store/crf671p58f4ssicdbpzkfrx2yl9sn420-anki-addons/ankimon/updateinfos.md'

Starting main loop...
2025-05-24 12:14:57,961:WARNING:waitress: unhandled close event
```
What would be the best approach here to make it work? would you need to patch the addon and make it write to a tmpdir? Is this what `processUserFiles` for or am I misunderstanding?
