From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frida-tools: hanging on ios devices
Date: Tue, 15 Jul 2025 12:30:06 +0000
Message-ID: <405535.c3073415594@nixpkgs.nixlore.dev>
In-Reply-To: <405535@nixpkgs.nixlore.dev>
References: <405535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405535#issuecomment-3073415594
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some new information, I just tested this with the latest version of frida-python and frida-tools ( https://github.com/NixOS/nixpkgs/pull/425408 ).

It still doesn't work properly, but I get the following output from frida-ps 

```
> ./result/bin/frida-ps -U -a
Failed to enumerate applications: unexpectedly timed out while waiting for interfaces to become ready
```

usbmuxd gives me the following output

```
usbmuxd[142015]: [1] Client 10 command received in the wrong state, got 1 but want 0
usbmuxd[142015]: [2] Attempted to connect to nonexistent device -1
```

Running the following usbmuxd

```
/nix/store/wjja705n0f1qm1ngb6zr1d0hxd9yvik2-usbmuxd-1.1.1+date=2023-05-05/bin/usbmuxd -U usbmux -v
```

Using the configuration 

```nix
  services.usbmuxd = {
    enable = true;
  };
```

Previously I bumped usbmuxd to a newer version, but doesn't seem to be that.

```
  services.usbmuxd = {
    enable = true;
    # ensure the latest version
    package = pkgs.usbmuxd.overrideAttrs (old: {
      version = "1.1.1+date=2025-02-01";
      src = pkgs.fetchFromGitHub {
        owner = "libimobiledevice";
        repo = "usbmuxd";
        rev = "523f7004dce885fe38b4f80e34a8f76dc8ea98b5";
        sha256 = "sha256-U8SK1n1fLjYqlzAH2eU4MLBIM+QMAt35sEbY9EVGrfQ=";
      };
    });
  };
```

I tried your suggestion of killing the server on the ios device over ssh, but that didn't seem to change anything as well. Anything else? Maybe bad cable?
