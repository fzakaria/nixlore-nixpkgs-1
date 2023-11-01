From: "qdlmcfresh" <qdlmcfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfprint-2-tod1-elan: init at 0.0.8
Date: Wed, 01 Nov 2023 04:31:16 +0000
Message-ID: <264410.rc1378381667@nixpkgs.nixlore.dev>
In-Reply-To: <264410.rc1378270315@nixpkgs.nixlore.dev>
References: <264410@nixpkgs.nixlore.dev> <264410.rc1378270315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264410#discussion_r1378381667
X-GitHub-Login: qdlmcfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint-2-tod1-elan/default.nix b/pkgs/development/libraries/libfprint-2-tod1-elan/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +
> +  src = fetchzip {
> +    url = "https://download.lenovo.com/pccbbs/mobiles/r1slf01w.zip";
> +    sha256 = "sha256-eY3QsoiBMVuIlT9XY2wI5kc89opgHE7nQa9n71vFpsM=";
> +  };
> +
> +  nativeBuildInputs = [ unzip ];

Yes, the driver is getting loaded and is working fine with  libfprint-tod.
```
❯ sudo systemctl status fprintd.service          
Place your finger on the fingerprint reader
● fprintd.service - Fingerprint Authentication Daemon
     Loaded: loaded (/etc/systemd/system/fprintd.service; linked; preset: enabled)
    Drop-In: /nix/store/7vb6kgw1cyja6j7vyiraxv97qxbdfjjg-system-units/fprintd.service.d
             └─overrides.conf
     Active: active (running) since Wed 2023-11-01 05:18:03 CET; 2s ago
       Docs: man:fprintd(1)
   Main PID: 141456 (fprintd)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
      Tasks: 7 (limit: 37922)
     Memory: 3.3M
        CPU: 80ms
     CGroup: /system.slice/fprintd.service
             └─141456 /nix/store/8md2307rwb0cp6zghcs329387hj2dw7y-fprintd-tod-1.90.9/libexec/fprintd

Nov 01 05:18:03 thinkbook14 systemd[1]: Starting Fingerprint Authentication Daemon...
Nov 01 05:18:03 thinkbook14 systemd[1]: Started Fingerprint Authentication Daemon.
```
And patchelf is getting run in `buildPhase`, is there something wrong with that or am i missing something?
