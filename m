From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: Can't declare devices in nixos config unless overrideDevice is false
Date: Mon, 17 Mar 2025 19:03:45 +0000
Message-ID: <326704.c2730557357@nixpkgs.nixlore.dev>
In-Reply-To: <326704@nixpkgs.nixlore.dev>
References: <326704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326704#issuecomment-2730557357
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How I am debugging it:

```
> less /etc/systemd/system/syncthing-init.service                                                                                     
less /nix/store/xv1c234wdgliizk3pmxlfczzzbcqy8wh-merge-syncthing-config
```

pick the script, run manually with debugging on:

```
> env RUNTIME_DIRECTORY=/tmp bash -x /nix/store/xv1c234wdgliizk3pmxlfczzzbcqy8wh-merge-syncthing-config
```

Pick one of the curl commands:

```
+ curl -d '{"autoAcceptFolders":false,"deviceID":"...","id":"...","name":"..."}' -X POST 127.0.0.1:8384/rest/config/devices
```


Execute manually:

```
> ^curl -d '{"autoAcceptFolders":false,"deviceID":...","id":"...","name":"..."}' -X POST 127.0.0.1:8384/rest/config/devices
CSRF Error
```
