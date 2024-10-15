From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vmware-workstation: 17.5.2 -> 17.6.1
Date: Tue, 15 Oct 2024 16:18:22 +0000
Message-ID: <343028.c2414466126@nixpkgs.nixlore.dev>
In-Reply-To: <343028@nixpkgs.nixlore.dev>
References: <343028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343028#issuecomment-2414466126
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Does the download work for you?

It does, yes.


On the topic of removing broken things, what about `enableInstaller`? It doesn't even build today, needs quite a lot of code and even the original PR (#169966) mentioned[^1] that it's useless in NixOS (and I don't see how it would work outside NixOS, because the installer would have to write into nix store anyway?)

`enableMacOSGuests` seems to build successfully at least, but something to note is that if we updated the `com.vmware.fusion.zip.tar` to `13.6.1`, it would no longer have the darwin guest tool isos. VMWare docs say[^2] that Workstation now downloads the needed guest tools from https://packages-prod.broadcom.com/tools/frozen/, and darwin isos are there so I think we can assume it's fine to remove the darwin iso code from here aswell?

[^1]: > `vmware-workstation` package includes `enableInstaller` option to output `vmware-installer` binary and databases which won't work anyway due to non-FHS of NixOS
[^2]: https://docs.vmware.com/en/VMware-Tools/12.5.0/com.vmware.vsphere.vmwaretools.doc/GUID-D8892B15-73A5-4FCE-AB7D-56C2C90BD951.html
	![image](https://github.com/user-attachments/assets/7293e56d-f326-4c3c-842b-8ee4e63cf70d)
