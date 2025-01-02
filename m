From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: systemd missing explicit openssl dependency
Date: Thu, 02 Jan 2025 00:30:07 +0000
Message-ID: <369446.c2567199212@nixpkgs.nixlore.dev>
In-Reply-To: <369446@nixpkgs.nixlore.dev>
References: <369446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369446#issuecomment-2567199212
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have created https://github.com/NixOS/nixpkgs/pull/370076 as draft, do you mind to test that out? 
FYI: It will rebuild all dependencies, that rely on systemd, which are about 700 on my kde environment.
But that should be anyways the case on your setup as you overlay the systemd package.
Be aware that the pr itself is based on staging, tho it could rebuild a lot more other packages on your system, you might want to just patch that specific change.

In overall, if you just want to override the systemd package that is used, you might want to consider something like 

```
systemd.package = (
    pkgs.systemd.override {
      withApparmor = false;
      withAudit = false;
      withCoredump = false;
      withCryptsetup = false;
      withDocumentation = false;
      withFido2 = false;
      withHomed = false;
      withImportd = false;
      withIptables = false;
      withKexectools = false;
      withLocaled = false;
      withPasswordQuality = false;
      withPolkit = false;
      withPortabled = false;
      withRemote = false;
      withRepart = false;
      withTpm2Tss = false;
      withVmspawn = false;
    }
  );

```



About your overall issue, please be aware that you need to disable the [coredump module](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=systemd.coredump.enable), if you compile systemd without coredump support (otherwise them module does fail)
