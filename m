From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvirt: 9.10.0 -> 10.0.0
Date: Mon, 29 Jan 2024 17:13:10 +0000
Message-ID: <281303.c1915197368@nixpkgs.nixlore.dev>
In-Reply-To: <281303@nixpkgs.nixlore.dev>
References: <281303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281303#issuecomment-1915197368
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I understand, these are the packages that fail to build:

### `nixops_unstable`
```
Checking runtime dependencies for nixops-2.0.0-py3-none-any.whl
  - prettytable<0.8.0,>=0.7.2 not satisfied by version 3.9.0
```
- is there an issue with nixops 2?

### `vagrant`
```
       > Running phase: installCheckPhase
       > Vagrant failed to initialize at a very early stage:
       >
       > The executable 'cmd.exe' Vagrant is trying to run was not
       > found in the PATH variable. This is an error. Please verify
       > this software is installed and on the path.
```
### `virt-manager`
```
libvirt.libvirtError: unsupported configuration: hotplug is not supported for hostdev subsys type 'default'


TESTSUITE: Didn't find grep=not supported by the connection driver: virDomainAttachDevice
```
- is it looking for the string `not supported by the connection driver` but finding `unsupported configuration: hotplug is not supported for hostdev subsys type 'default'` ?
