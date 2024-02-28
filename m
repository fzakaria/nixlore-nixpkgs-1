From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pipewire: add configPackages options
Date: Wed, 28 Feb 2024 13:12:01 +0000
Message-ID: <282377.c1968956187@nixpkgs.nixlore.dev>
In-Reply-To: <282377@nixpkgs.nixlore.dev>
References: <282377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282377#issuecomment-1968956187
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR seems to have broken `systemWide = true;`. No device is detected when the option is set, while setting it to false makes audio work again. No relevant logs from system's `pipewire.service`, but `wireplumber.service` is giving some errors I didn't notice on previous sessions:
```
wireplumber[33398]: [3:19:05.834753832] [33398]  INFO IPAManager ipa_manager.cpp:143 libcamera is not installed. Adding '/nix/store/src/ipa' to the IPA search path
wireplumber[33398]: [3:19:05.835801344] [33398]  INFO Camera camera_manager.cpp:284 libcamera v0.2.0
systemd[1]: Started Multimedia Service Session Manager.
wireplumber[33398]: <WpPortalPermissionStorePlugin:0x1302300> Failed to call Lookup: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name is not activatable
wireplumber[33398]: <WpPortalPermissionStorePlugin:0x1302300> Failed to call Lookup: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name is not activatable
```
