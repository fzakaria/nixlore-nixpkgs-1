From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker-compose v1 fails to bring up any compose file with podman v5.0
Date: Wed, 08 May 2024 19:26:46 +0000
Message-ID: <306398.c2101278038@nixpkgs.nixlore.dev>
In-Reply-To: <306398@nixpkgs.nixlore.dev>
References: <306398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306398#issuecomment-2101278038
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How to reproduce this problem? If I try to use `docker-compose_1`, the command crashes due to https://stackoverflow.com/questions/77641240/getting-docker-compose-typeerror-kwargs-from-env-got-an-unexpected-keyword-ar.
```console
[~/nixpkgs]$ nix-shell -I nixpkgs=. -p podman -p docker-compose_1 --pure

[nix-shell:~/nixpkgs]$ docker-compose up
ERROR: Top level object in './docker-compose.yaml' needs to be an object not '<class 'NoneType'>'.

[nix-shell:~/nixpkgs]$ echo "version: '3.4'" > docker-compose.yaml

[nix-shell:~/nixpkgs]$ docker-compose up
Traceback (most recent call last):
  File "/nix/store/ryfm1jy98zr3k7a6ym7acc4nck7bia7v-docker-compose-1.29.2/bin/.docker-compose-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/ryfm1jy98zr3k7a6ym7acc4nck7bia7v-docker-compose-1.29.2/lib/python3.11/site-packages/compose/cli/main.py", line 81, in main
    command_func()
  File "/nix/store/ryfm1jy98zr3k7a6ym7acc4nck7bia7v-docker-compose-1.29.2/lib/python3.11/site-packages/compose/cli/main.py", line 200, in perform_command
    project = project_from_options('.', options)
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ryfm1jy98zr3k7a6ym7acc4nck7bia7v-docker-compose-1.29.2/lib/python3.11/site-packages/compose/cli/command.py", line 60, in project_from_options
    return get_project(
           ^^^^^^^^^^^^
  File "/nix/store/ryfm1jy98zr3k7a6ym7acc4nck7bia7v-docker-compose-1.29.2/lib/python3.11/site-packages/compose/cli/command.py", line 152, in get_project
    client = get_client(
             ^^^^^^^^^^^
  File "/nix/store/ryfm1jy98zr3k7a6ym7acc4nck7bia7v-docker-compose-1.29.2/lib/python3.11/site-packages/compose/cli/docker_client.py", line 41, in get_client
    client = docker_client(
             ^^^^^^^^^^^^^^
  File "/nix/store/ryfm1jy98zr3k7a6ym7acc4nck7bia7v-docker-compose-1.29.2/lib/python3.11/site-packages/compose/cli/docker_client.py", line 124, in docker_client
    kwargs = kwargs_from_env(environment=environment, ssl_version=tls_version)
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
TypeError: kwargs_from_env() got an unexpected keyword argument 'ssl_version'

[nix-shell:~/nixpkgs]$ 
```
