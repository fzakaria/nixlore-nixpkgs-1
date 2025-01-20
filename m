From: "tsandrini" <tsandrini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pywalfox-native: `pywalfox install` fails
Date: Mon, 20 Jan 2025 18:00:30 +0000
Message-ID: <281377.c2603002788@nixpkgs.nixlore.dev>
In-Reply-To: <281377@nixpkgs.nixlore.dev>
References: <281377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281377#issuecomment-2603002788
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fxzzi Hi!

I'm not super familiar with librewolf, so please correct me if anything is wrong. Anyway, I tried installing librewolf on two of my systems (I haven't ever used it before on these systems) and used the current version of `pywalfox-native` (rev `7ecbbb193e6a7dab424bf3128adfa7e2d0fa6ff9`), installed the pywalfox plugin from the store and everything worked. Can you please try it out with this version instead? Also please try it both with `pywalfox install` and `pywalfox install --browser librewolf`.

Regarding the version, what you refer to `2.8.0rc1` isn't a real tag, it seems to be a hotfix pushed directly into a testing branch of pypi without any versioning in git. nixpkgs is a source based repository, meaning that if there is a source we will always use that instead of other seemingly random tarballs. That is why `2.8.0rc1` isn't here in nixpkgs. The pywalfox-native messenger repo isn't super active unfortunately. Judging from the recursive diff between nixpkgs master and `2.8.0rc1`
```diff
< DAEMON_VERSION = '2.8.0rc1'
---
> DAEMON_VERSION = '2.8.0'
19a20
> BIN_PATH_WIN = os.path.join(APP_PATH, 'bin/win.bat')
diff -r pywalfox-2.8.0rc1/pywalfox/fetcher.py pywalfox-native/pywalfox/fetcher.py
5a6,10
> def create_error(err):
>     error_message = 'Failed to read colors: {0}'.format(err)
>     logging.error(error_message)
>     return (False, None, error_message)
>
32,36c37,42
<
<     except (IOError, JSONDecodeError):
<         error_message = 'Could not read colors from: %s' % PYWAL_COLORS_PATH
<         logging.error(error_message)
<         return (False, None, error_message)
---
>     except JSONDecodeError as err:
>         return create_error(err)
>     except IOError as err:
>         return create_error(err)
>     except:
>         return create_error(sys.exc_info()[1])
diff -r pywalfox-2.8.0rc1/pywalfox/install.py pywalfox-native/pywalfox/install.py
6c6
< from .config import APP_PATH, HOME_PATH
---
> from .config import APP_PATH, HOME_PATH, BIN_PATH_WIN
176c176
< def win_setup(manifest_path_key, bin_path):
---
> def win_setup(manifest_path_key):
195c195
<     copy_manifest(MANIFEST_TARGET_PATH_WIN, bin_path)
---
>     copy_manifest(MANIFEST_TARGET_PATH_WIN, BIN_PATH_WIN)
224c224
<         win_setup(manifest_path_key, bin_path)
---
>         win_setup(manifest_path_key)
diff -r pywalfox-2.8.0rc1/pywalfox/__main__.py pywalfox-native/pywalfox/__main__.py
63d62
<         default=EXECUTABLE_PATH,
132a132,136
> def no_executable():
>     print('Could not find executable path, please re-run the installation with:')
>     print('pywalfox install --executable <path-to-pywalfox-executable>')
>     sys.exit(1)
>
167,170c171
<
<         if not args.custom_path:
<             path_to_use = EXECUTABLE_PATH
<         else:
---
>         if args.custom_path:
171a173,181
>         else:
>             # Try to find a valid path
>             if not os.path.isabs(path_to_use):
>                 path_to_use = os.path.join(
>                     os.path.dirname(os.path.abspath(__file__)),
>                     os.path.basename(__file__)
>                 )
>             if not os.path.isabs(path_to_use) or "__main__.py" in path_to_use:
>                 no_executable()
174,176c184
<             print('Could not find executable path, please re-run the installation:')
<             print('pywalfox install --executable <path-to-pywalfox-executable>')
<             sys.exit(1)
---
>             no_executable()
```
It seems like the nixpkgs master should be newer and cover this case as well + this version has some newer guix related fixes, hence it indeed should be the most recent one, so please report if it works for you, otherwise I can patch it on our side. Thank you.
