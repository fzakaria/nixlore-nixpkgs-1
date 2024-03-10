From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tuya-device-sharing-sdk: init at 0.2.0, home-assistant: update component-packages
Date: Sun, 10 Mar 2024 12:26:23 +0000
Message-ID: <294706.rc1518837381@nixpkgs.nixlore.dev>
In-Reply-To: <294706.rc1518834853@nixpkgs.nixlore.dev>
References: <294706@nixpkgs.nixlore.dev> <294706.rc1518834853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294706#discussion_r1518837381
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix b/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-fu8zh59wlnxtstNbNL8mIm10tiXy22oPbi6oUy5x8c8=";
> +  };
> +
> +  postPatch = ''
> +    touch requirements.txt
> +  '';

I don't know, it looks like that file is missing from PyPi.
Without it I get this error during the `buildPhase`:
```
python3.11-tuya-device-sharing-sdk> Running phase: buildPhase
python3.11-tuya-device-sharing-sdk> Executing setuptoolsBuildPhase
python3.11-tuya-device-sharing-sdk> Traceback (most recent call last):
python3.11-tuya-device-sharing-sdk>   File "/build/tuya-device-sharing-sdk-0.2.0/nix_run_setup", line 8, in <module>
python3.11-tuya-device-sharing-sdk>     exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
python3.11-tuya-device-sharing-sdk>   File "setup.py", line 42, in <module>
python3.11-tuya-device-sharing-sdk>     install_requires=requirements(),
python3.11-tuya-device-sharing-sdk>                      ^^^^^^^^^^^^^^
python3.11-tuya-device-sharing-sdk>   File "setup.py", line 7, in requirements
python3.11-tuya-device-sharing-sdk>     with open("requirements.txt") as fileobj:
python3.11-tuya-device-sharing-sdk>          ^^^^^^^^^^^^^^^^^^^^^^^^
python3.11-tuya-device-sharing-sdk> FileNotFoundError: [Errno 2] No such file or directory: 'requirements.txt'
python3.11-tuya-device-sharing-sdk> /nix/store/v099hqvw5z87423p4hz1vfhzaqa07dii-stdenv-linux/setup: line 1578: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/3gifp0n7gvw3hizh8fh17sfvz1fd4y6x-python3.11-tuya-device-sharing-sdk-0.2.0.drv' failed with exit code 1;
       last 10 log lines:
       >   File "/build/tuya-device-sharing-sdk-0.2.0/nix_run_setup", line 8, in <module>
       >     exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
       >   File "setup.py", line 42, in <module>
       >     install_requires=requirements(),
       >                      ^^^^^^^^^^^^^^
       >   File "setup.py", line 7, in requirements
       >     with open("requirements.txt") as fileobj:
       >          ^^^^^^^^^^^^^^^^^^^^^^^^
       > FileNotFoundError: [Errno 2] No such file or directory: 'requirements.txt'
       > /nix/store/v099hqvw5z87423p4hz1vfhzaqa07dii-stdenv-linux/setup: line 1578: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/3gifp0n7gvw3hizh8fh17sfvz1fd4y6x-python3.11-tuya-device-sharing-sdk-0.2.0.drv'.
```
